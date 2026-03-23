<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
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
</script>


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
					Dim MindRS
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim Meld
					Dim MeldNa
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim MindRSINR
					Dim MindRSBIL
					Dim MindRSNa
					Dim conn_mind
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm4
					Dim adCmdText
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim CalculNa
					Dim MessageCode
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim iDate

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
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
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

' *******************************************************************************************************
' * Step1: Display the Lab data of a selected Liver Recipient from scroll bar
' *******************************************************************************************************
			If not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" and objRS2("Organ")="Liver" Then

			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtCreatinine"))=0 Then
						strSQL = strSQL & ", Creatinine = Null"
					Else
						strSQL = strSQL & ", Creatinine = "& CDbl(Request.Form("txtCreatinine"))
					End If
					strSQL = strSQL & ", CreatinineST = '"& Cstr(Request.Form("txtCreatinineST")) & "'"
					If Len(Request.Form("txtAlbumin"))=0 Then
						strSQL = strSQL & ", Albumin = Null"
					Else
						strSQL = strSQL & ", Albumin = "& CDbl(Request.Form("txtAlbumin"))
					End If
					strSQL = strSQL & ", AlbuminST = '" &Cstr(Request.Form("txtAlbuminST")) & "'"
					If Len(Request.Form("txtWBC"))=0 Then
						strSQL = strSQL & ", WBC = Null"
					Else
						strSQL = strSQL & ", WBC = "& CDbl(Request.Form("txtWBC"))
					End If
					If Len(Request.Form("txtHCT"))=0 Then
						strSQL = strSQL & ", HCT = Null"
					Else
						strSQL = strSQL & ", HCT = "& CInt(Request.Form("txtHCT"))
					End If
					If Len(Request.Form("txtPLTs"))=0 Then
						strSQL = strSQL & ", PLTs = Null"
					Else
						strSQL = strSQL & ", PLTs = "& CDbl(Request.Form("txtPLTs"))
					End If
					If Len(Request.Form("txtAFP"))=0 Then
						strSQL = strSQL & ", AFP = Null"
					Else
						strSQL = strSQL & ", AFP = "& CDbl(Request.Form("txtAFP"))
					End If
					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxLClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtLabDate"))=0 Then
						strSQL = strSQL & ", LLabDate = Null"
					Else
						strSQL = strSQL & ", LLabDate = '"& Cstr(Request.Form("txtLabDate"))&"'"
					End If
					If Len(Request.Form("txtTotBilirubin"))=0 Then
						strSQL = strSQL & ", TotBilirubin = Null"
					Else
						strSQL = strSQL & ", TotBilirubin = "& CDbl(Request.Form("txtTotBilirubin"))
					End If

					strSQL = strSQL & ", TotBilirubinST = '"& Cstr(Request.Form("txtTotBilirubinST")) & "'"
					If Len(Request.Form("txtSGOT"))=0 Then
						strSQL = strSQL & ", SGOT = Null"
					Else
						strSQL = strSQL & ", SGOT = "& CDbl(Request.Form("txtSGOT"))
					End If

					strSQL = strSQL & ", SGOTST = '"& Cstr(Request.Form("txtSGOTST")) & "'"
					If Len(Request.Form("txtSGPT"))=0 Then
						strSQL = strSQL & ", SGPT = Null"
					Else
						strSQL = strSQL & ", SGPT = "& CDbl(Request.Form("txtSGPT"))
					End If

					strSQL = strSQL & ", SGPTST = '"& Cstr(Request.Form("txtSGPTST")) & "'"
					If Len(Request.Form("txtAlkalinePhos"))=0 Then
						strSQL = strSQL & ", AlkalinePhos = Null"
					Else
						strSQL = strSQL & ", AlkalinePhos = "& CDbl(Request.Form("txtAlkalinePhos"))
					End If

					strSQL = strSQL & ", AlkalinePhosST = '"& Cstr(Request.Form("txtAlkalinePhosST")) & "'"
					If Len(Request.Form("txtProthrombinTime"))=0 Then
						strSQL = strSQL & ", ProthrombinTime = Null"
					Else
						strSQL = strSQL & ", ProthrombinTime = "& CDbl(Request.Form("txtProthrombinTime"))
					End If

					strSQL = strSQL & ", ProthrombinTimeST = '"& Cstr(Request.Form("txtProthrombinTimeST")) & "'"
					If Len(Request.Form("txtProthrombinControl"))=0 Then
						strSQL = strSQL & ", ProthrombinControl = Null"
					Else
						strSQL = strSQL & ", ProthrombinControl = "& CDbl(Request.Form("txtProthrombinControl"))
					End If

					strSQL = strSQL & ", ProthrombinControlST = '"& Cstr(Request.Form("txtProthrombinControlST")) & "'"
					If Len(Request.Form("txtProthrombin"))=0 Then
						strSQL = strSQL & ", Prothrombin = Null"
					Else
						strSQL = strSQL & ", Prothrombin = "& CDbl(Request.Form("txtProthrombin"))
					End If
					strSQL = strSQL & ", ProthrombinST = '"& Cstr(Request.Form("txtProthrombinST")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

				If Request.Form("btnSubmit") = "Calcul" Then
					If not (Len(Request.Form("txtCreatinine"))=0 or Len(Request.Form("txtBilirubin"))=0 or Len(Request.Form("txtINR"))=0) Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into MELDScore (ReferralID "
					strValues = "Values (" &CStr(Request.QueryString("Referral")) &" "

					'Add the value if present
					If Len(Request.Form("txtScoreDate"))>0 Then
					strInsert = strInsert & ", ScoreDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtScoreDate")) & "' "
					End If

					strInsert = strInsert & ", Creatinine"
					strValues = strValues &", "& CDbl(Request.Form("txtCreatinine"))

					strInsert = strInsert & ", Bilirubin"
					strValues = strValues &", "& CDbl(Request.Form("txtBilirubin"))

					strInsert = strInsert & ", INR"
					strValues = strValues &", "& CDbl(Request.Form("txtINR"))



					strInsert = strInsert & ", Score"


					If Request.Form("txtCreatinine")<1 then
					CalculCr=1
					ElseIf Request.Form("txtCreatinine")>4 then
					CalculCr=4
					Else CalculCr=Round(Request.Form("txtCreatinine"),1)
					End if
					If objRS2("DialysisType")="Hemodialysis" then
					CalculCr=4
					End If

					If Request.Form("txtBilirubin")<1 then
					CalculBil=1
					Else CalculBil=Round(Request.Form("txtBilirubin"),1)
					End if
					If Request.Form("txtINR")<1 then
					CalculINR=1
					Else CalculINR=Round(Request.Form("txtINR"),1)
					End if
					Meld=CLng((0.957*Log(CalculCr) + 0.378*Log(CalculBil) + 1.120*Log(CalculINR)+0.643)*10)
					If Meld>40 then
					strValues = strValues &", " &CLng(40)
					Else
					strValues = strValues &", " &Meld
					End IF


					If Len(Request.Form("txtNa"))>0 Then
					        strInsert = strInsert & ", Na"
					        strValues = strValues &", "& CDbl(Request.Form("txtNa"))

					        if Request.Form("txtNa") < 125 then
					            CalculNa = 125
                             elseif Request.Form("txtNa") > 137 then
                                CalculNa = 137
                             else
                                CalculNa = Round(Request.Form("txtNa"),1)
                             End If

					        If Meld>40 then
					             Meld = 40
					        End If
					        If Meld>11 then
					        MeldNa = CLng(Meld + 1.32 * (137 - CalculNa) - (0.033 * Meld *(137 - CalculNa)))
        					else
        					MeldNa=Meld
        					End If

					        strInsert = strInsert & ", ScoreNa"
					        strValues = strValues &", " &MeldNa
					End If

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strInsert &") "& strValues &")"
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing




					Else
					MessageCode = 1
					End If
				End If

			If Request.Form("Action") = "ImportMELDScore" Then
					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result, collect_dttm as LabDate FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and  (collect_dttm between dateadd(d,-9,getdate()) and dateadd(d,1,getdate()) ) and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
					Set MindRSINR = conn_mind.Execute("SELECT code=Trim(test_mcode),result, collect_dttm as LabDate FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('PROINR') and  (collect_dttm between dateadd(d,-9,getdate()) and dateadd(d,1,getdate()) ) and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
					Set MindRSBIL = conn_mind.Execute("SELECT code=Trim(test_mcode),result, collect_dttm as LabDate FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('BIL') and  (collect_dttm between dateadd(d,-9,getdate()) and dateadd(d,1,getdate()) ) and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
                    Set MindRSNa = conn_mind.Execute("SELECT code=Trim(test_mcode),result, collect_dttm as LabDate FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('NA') and  (collect_dttm between dateadd(d,-9,getdate()) and dateadd(d,1,getdate()) ) and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")

					Do While not MindRS.EOF

					If IsNull(MindRS("result")) then

					Else

						iDate= MindRS("LabDate")

						'Verify if iDate is in MELDScore table already
						Set objRS1 =  Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * from MELDScore Where ReferralID =" & Request.QueryString("Referral")&" and ScoreDate='"& Cstr(iDate) & "' ", Oconn, 1, 3

					If objRS1.EOF then


						MindRSINR.MoveFirst
						Do until MindRSINR("LabDate")=iDate
							MindRSINR.MoveNext
							If MindRSINR.EOF then Exit Do End IF
						Loop

						MindRSBIL.MoveFirst
						Do until MindRSBIL("LabDate")=iDate
							MindRSBIL.MoveNext
							If MindRSBIL.EOF then Exit Do End IF
						Loop

						MindRSNa.MoveFirst
						Do until MindRSNa("LabDate")=iDate
							MindRSNa.MoveNext
							If MindRSNa.EOF then Exit Do End IF
						Loop

						If not MindRSINR.EOF and not MindRSBIL.EOF then

						If IsNumeric(MindRSINR("result")) and   IsNumeric(MindRSBIL("result")) then
						      If MindRS("result")<1 then
								CalculCr=1
							ElseIf MindRS("result")>4 then
								CalculCr=4
							ElseIf objRS2("DialysisType")="Hemodialysis" then
					            CalculCr=4
							else CalculCr=Round(MindRS("result"),1)
							end IF
					    		If MindRSINR("result")<1 then CalculINR=1 else if MindRSINR("result")>=1 then CalculINR=Round(MindRSINR("result"),1) end IF
							If MindRSBIL("result")<1 then CalculBil=1 else if MindRSBIL("result")>=1 then CalculBil=Round(MindRSBIL("result"),1) end IF




							'Set required variables
							adCmdText = 1

							'Start building the SQL string
							strInsert = "Insert into MELDScore (ReferralID "
							strValues = "Values (" &CStr(Request.QueryString("Referral")) &" "

							'Add the value if present
							strInsert = strInsert & ", ScoreDate"
							strValues = strValues &", '"& Cstr(iDate) & "' "


							strInsert = strInsert & ", Creatinine"
							strValues = strValues &", "&MindRS("result")

							strInsert = strInsert & ", Bilirubin"
							strValues = strValues &", "&MindRSBIL("result")

							strInsert = strInsert & ", INR"
							strValues = strValues &", "&MindRSINR("result")

							strInsert = strInsert & ", Score"
							Meld=CLng((0.957*Log(CalculCr) + 0.378*Log(CalculBil) + 1.120*Log(CalculINR)+0.643)*10)
							If Meld>40 then
							strValues = strValues &", " &CLng(40)
							Else
							strValues = strValues &", " &Meld
							End IF

                            If not MindRSNa.EOF then

						    If  IsNumeric(MindRSNa("result")) then
						          if MindRSNa("result") < 125 then
					                CalculNa = 125
                                 elseif MindRSNa("result") > 137 then
                                    CalculNa = 137
                                 else
                                    CalculNa = Round(MindRSNa("result"),1)
                                 End If

						     strInsert = strInsert & ", Na"
						  	 strValues = strValues &", "&MindRSNa("result")


							     If Meld>40 then
					                 Meld = 40
					            End If
					            If Meld>11 then
					            MeldNa = CLng(Meld + 1.32 * (137 - CalculNa) - (0.033 * Meld *(137 - CalculNa)))
        					    else
        					    MeldNa=Meld
        					    End If

					            strInsert = strInsert & ", ScoreNa"
					            strValues = strValues &", " &MeldNa


                             End If

						   End If


							'Create the command object
							Set objCmd3 = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd3.ActiveConnection = oConn
							objCmd3.CommandText = strInsert &") "& strValues &")"
							objCmd3.CommandType = adCmdText

							'Execute the command
							objCmd3.Execute

							'Close and dereference database objects
							Set objCmd3 = Nothing

                        End If
						End If



					End If
					'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
					End If
					MindRS.MoveNext
					Loop

					MindRS.Close
					MindRSINR.Close
					MindRSBIL.Close
					MindRSNa.Close
					Set MindRS = Nothing
					set MindRSINR=Nothing
					set MindRSBIL=Nothing
					set MindRSNa=Nothing
					conn_mind.Close
					Set conn_mind = Nothing

			End If

				If Request.Form("btnSubmit") = "Add Score" Then
					If not Len(Request.Form("txtNewMeld"))=0 Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into MELDScore (ReferralID "
					strValues = "Values (" &CStr(Request.QueryString("Referral")) &" "

					'Add the value if present
					If Len(Request.Form("txtScoreDate"))>0 Then
					strInsert = strInsert & ", ScoreDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtScoreDate")) & "' "
					End If

					strInsert = strInsert & ", Score"
					strValues = strValues &", "& CLng(Request.Form("txtNewMeld"))

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strInsert &") "& strValues &")"
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					'Add reminder in 3 months update Meld score from UNOS

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into Reminder (PatientID "
					strValues = "Values (" &CStr(Request.QueryString("ID")) &" "

					'Add the value if present

					strInsert = strInsert & ", ReminderDate"
					strValues = strValues &", '"& Cstr(DateAdd("m",3, Request.Form("txtScoreDate")))& "'  "
					strInsert = strInsert & ", Reminder"
					strValues = strValues &", 'Update MELD score from UNOS' "

					strInsert = strInsert & ", ReminderFor"
					strValues = strValues &", '"&Cstr(objRS2("EmployFName")&" "&objRS2("EmployLName"))&"' "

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

					Else

					End If



				End If


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="labData.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
									<td width="35%" bgcolor="#dbdbdb">Most recent Absolute Creatinine</td>
									<td width="20%"><input type=text name=txtCreatinine onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value=<%=objRS("Creatinine")%>>mg/dl</td>
									<td width="10%" bgcolor="#dbdbdb">ST=</td>
									<td width="35%"><Select name=txtCreatinineST >
											<Option <% If objRS("CreatinineST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CreatinineST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("CreatinineST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("CreatinineST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("CreatinineST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr ></tr>
								<tr>
									<td bgcolor="#dbdbdb">Total Serum Albumin</td>
									<td><input type=text name=txtAlbumin size=5 onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 value="<%=objRS("Albumin")%>">g/dl</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtAlbuminST >
											<Option <% If objRS("AlbuminST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AlbuminST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("AlbuminST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("AlbuminST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("AlbuminST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr ><td colspan="4"> <hr></td>
								</tr>
								<tr>
									<td bgcolor="#dbdbdb" colspan="2">Most Recent Pre-Transplant Lab Date:  <input type=text name=txtLabDate onBlur="validate_date(this,'Lab Date')" maxlength=10 size=10 value="<%=objRS("LLabDate")%>"></td>
									<td colspan="2"> </td>
								</tr>
								</table>

								<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr></tr>
								<tr><td width="15%"></td>
									<td width="20%" bgcolor="#dbdbdb">Total Bilirubin</td>
									<td width="20%"><input type=text name=txtTotBilirubin onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("TotBilirubin")%>">mg/dl</td>
									<td width="10%" bgcolor="#dbdbdb">ST=</td>
									<td width="35%"><Select name=txtTotBilirubinST >
											<Option <% If objRS("TotBilirubinST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("TotBilirubinST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("TotBilirubinST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("TotBilirubinST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("TotBilirubinST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">SGOT/AST</td>
									<td><input type=text name=txtSGOT onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("SGOT")%>">U/L</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtSGOTST >
											<Option <% If objRS("SGOTST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SGOTST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("SGOTST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("SGOTST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("SGOTST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">SGPT/ALT</td>
									<td><input type=text name=txtSGPT onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("SGPT")%>">U/L</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtSGPTST >
											<Option <% If objRS("SGPTST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("SGPTST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("SGPTST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("SGPTST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("SGPTST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">Alkaline Phosphate</td>
									<td><input type=text name=txtAlkalinePhos onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("AlkalinePhos")%>">units/L</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtAlkalinePhosST >
											<Option <% If objRS("AlkalinePhosST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AlkalinePhosST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("AlkalinePhosST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("AlkalinePhosST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("AlkalinePhosST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">Prothrombin Time</td>
									<td><input type=text name=txtProthrombinTime onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("ProthrombinTime")%>">seconds</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtProthrombinTimeST >
											<Option <% If objRS("ProthrombinTimeST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ProthrombinTimeST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("ProthrombinTimeST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("ProthrombinTimeST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("ProthrombinTimeST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb" >AND Control </td>
									<td><input type=text name=txtProthrombinControl onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("ProthrombinControl")%>">seconds</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtProthrombinControlST >
											<Option <% If objRS("ProthrombinControlST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ProthrombinControlST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("ProthrombinControlST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("ProthrombinControlST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("ProthrombinControlST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">OR Prothrombin </td>
									<td><input type=text name=txtProthrombin onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("Prothrombin")%>">INR</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtProthrombinST >
											<Option <% If objRS("ProthrombinST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("ProthrombinST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("ProthrombinST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("ProthrombinST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("ProthrombinST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">WBC</td>
									<td><input type=text name=txtWBC onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("WBC")%>"></td>
									<td></td>
									<td ></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">HCT</td>
									<td><input type=text name=txtHCT onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("HCT")%>"></td>
									<td></td>
									<td ></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">PLTs</td>
									<td><input type=text name=txtPLTs onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("PLTs")%>"></td>
									<td></td>
									<td ></td>
								</tr>
								<tr></tr>
								<tr><td></td>
									<td bgcolor="#dbdbdb">AFP level</td>
									<td><input type=text name=txtAFP onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("AFP")%>"></td>
									<td></td>
									<td ></td>
								</tr>
						<tr></tr>
						<tr>
							<td colspan="5">
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
							</form>

							</td>
						</tr>
						</Table>
						<hr color="#191995">

						<table border=0 cellpadding="0" cellspacing="0" width="100%">

						<tr>
							<td><p><font color="Red"><%If MessageCode = 1 Then
								Response.Write "You must enter Creatinine, Bilirubin and INR values to calculate a MELD Score"
								End If%></font></p></td>
						</tr>
						</table>
						<form action="labData.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
						<input type="hidden" name="Action" value="ImportMELDScore">
						<%If FullAccess then%>
						<input type=submit name=btnSubmit value="Import last 10 days scores">
						<%End If%>
						</form>
						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
									<td width="20%"><font face="Arial Black">MELD Scoring</font></td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Creatinine</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Bilirubin</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Prothrombin</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">Sodium</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">MELD</td>
									<td width="15%" bgcolor="#dbdbdb" align="Center">MELD_Na</td>

						</tr>
						<tr>
									<td align="right"><form action="labData.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="EvalMELDScore">
									Date: <input type=text name=txtScoreDate onBlur="validate_date(this,'Score Date')" maxlength=10 size=9 value="<%=Date%>"></td>
									<td ><input type=text name=txtCreatinine onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 >mg/dl</td>
									<td ><input type=text name=txtBilirubin onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 >mg/dl</td>
									<td><input type=text name=txtINR onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5>INR</td>
									<td><input type=text name=txtNa onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5>mEq/L</td>
									<td align="Center" colspan="2">
										<%If FullAccess then%>
										<input type=submit name=btnSubmit value="Calcul">
										<%End If%>
									</td>

									</form>
						</tr>

						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from MELDScore Where ReferralID =" & Request.QueryString("Referral")&" Order by ScoreDate DESC", Oconn, 1, 3

						Do While Not objRS1.EOF%>
						<tr>
									<td align="right"><Table border=0 cellpadding="0" cellspacing="0" width="100%">
															<tr><td width="54%" align="right">Date:</td>
																<td width="46%" align="center" ><%=objRS1("ScoreDate")%></td>
															</tr>
													</table>
													</td>
									<td align="Center"><%=objRS1("Creatinine")%><%If Len(objRS1("Creatinine"))>0 then response.write" mg/dl"%>&nbsp</td>
									<td align="Center"><%=objRS1("Bilirubin")%><%If Len(objRS1("Bilirubin"))>0 then response.write" mg/dl"%>&nbsp</td>
									<td align="Center"><%=objRS1("INR")%><%If Len(objRS1("INR"))>0 then response.write" INR"%>&nbsp</td>
									<td align="Center"><%=objRS1("Na")%><%If Len(objRS1("Na"))>0 then response.write" mEq/L"%>&nbsp</td>
									<td align="Center"><font face="Arial Black"><%=objRS1("Score")%>&nbsp</font></td>
									<td align="Center"><font face="Arial Black"><%=objRS1("ScoreNa")%>&nbsp</font></td>

						</tr>
						<%objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing	%>
						</table>



				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing


' *******************************************************************************************************
' * Step2: Display the Lab data of a selected Intestine Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" and objRS2("Organ")="Intestine"  Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtCreatinine"))=0 Then
						strSQL = strSQL & ", Creatinine = Null"
					Else
						strSQL = strSQL & ", Creatinine = "& CDbl(Request.Form("txtCreatinine"))
					End If
					strSQL = strSQL & ", CreatinineST = '"& Cstr(Request.Form("txtCreatinineST")) & "'"
					If Len(Request.Form("txtAlbumin"))=0 Then
						strSQL = strSQL & ", Albumin = Null"
					Else
						strSQL = strSQL & ", Albumin = "& CDbl(Request.Form("txtAlbumin"))
					End If
					strSQL = strSQL & ", AlbuminST = '" &Cstr(Request.Form("txtAlbuminST")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><form action="labData.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
									<input type="hidden" name="Action" value="Update" ID="Hidden1">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
									<td width="35%" bgcolor="#dbdbdb">Most recent Absolute Creatinine</td>
									<td width="20%"><input type=text name="txtCreatinine" onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("Creatinine")%>" ID="Text1">mg/dl</td>
									<td width="10%" bgcolor="#dbdbdb">ST=</td>
									<td width="35%"><Select name=txtCreatinineST ID="Select1">
											<Option <% If objRS("CreatinineST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CreatinineST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("CreatinineST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("CreatinineST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("CreatinineST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr ></tr>
								<tr>
									<td bgcolor="#dbdbdb">Total Serum Albumin</td>
									<td><input type=text name=txtAlbumin onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("Albumin")%>" ID="Text2">g/dl</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtAlbuminST ID="Select2">
											<Option <% If objRS("AlbuminST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AlbuminST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("AlbuminST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("AlbuminST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("AlbuminST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>

						</Table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" ID="Submit1">
								<Input Type="reset" Value="Reset" ID="Reset2" NAME="Reset2">
								<%End If%>
								</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

' *******************************************************************************************************
' * Step2: Display the Lab data of a selected K/P Recipient from scroll bar
' *******************************************************************************************************
			ElseIf not objRS2("PatientType")="Donor" and not objRS2("PatientType")="Outside Tx" and (objRS2("Organ")="Kidney" or objRS2("Organ")="Pancreas" or objRS2("Organ")="Pancreas Islet" or objRS2("Organ")="Kidney&Pancreas" or objRS2("Organ")="Kidney&Pancreas Islet") Then
				If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					If Len(Request.Form("txtCreatinine"))=0 Then
						strSQL = strSQL & ", Creatinine = Null"
					Else
						strSQL = strSQL & ", Creatinine = "& CDbl(Request.Form("txtCreatinine"))
					End If
					strSQL = strSQL & ", CreatinineST = '"& Cstr(Request.Form("txtCreatinineST")) & "'"
					If Len(Request.Form("txtAlbumin"))=0 Then
						strSQL = strSQL & ", Albumin = Null"
					Else
						strSQL = strSQL & ", Albumin = "& CDbl(Request.Form("txtAlbumin"))
					End If
					strSQL = strSQL & ", AlbuminST = '" &Cstr(Request.Form("txtAlbuminST")) & "'"



					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE PreTxKPClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					If Len(Request.Form("txtLabDate"))=0 Then
						strSQL = strSQL & ", KPLabDate = Null"
					Else
						strSQL = strSQL & ", KPLabDate = '"& Cstr(Request.Form("txtLabDate"))&"'"
					End If
					If Len(Request.Form("txtCrClear"))=0 Then
						strSQL = strSQL & ", CrClear = Null"
					Else
						strSQL = strSQL & ", CrClear = "& CDbl(Request.Form("txtCrClear"))
					End If

					strSQL = strSQL & ", CrST = '"& Cstr(Request.Form("txtCrST")) & "'"
					strSQL = strSQL & ", CrClearMethod = '" &Cstr(Request.Form("txtCrClearMethod")) & "'"
					If Len(Request.Form("txtGFRScore"))=0 Then
						strSQL = strSQL & ", GFRScore = Null"
					Else
						strSQL = strSQL & ", GFRScore = "& CDbl(Request.Form("txtGFRScore"))
					End If
					If Len(Request.Form("txtCpep"))=0 Then
						strSQL = strSQL & ", Cpep = Null"
					Else
						strSQL = strSQL & ", Cpep = "& CDbl(Request.Form("txtCpep"))
					End If
					If Len(Request.Form("txtCpepDate"))=0 Then
						strSQL = strSQL & ", CpepDate = Null"
					Else
						strSQL = strSQL & ", CpepDate = '"& Cstr(Request.Form("txtCpepDate"))&"'"
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="labData.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Requested on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
									<td width="35%" bgcolor="#dbdbdb">Most recent Absolute Creatinine</td>
									<td width="20%"><input type=text name=txtCreatinine onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value=<%=objRS("Creatinine")%>>mg/dl</td>
									<td width="10%" bgcolor="#dbdbdb">ST=</td>
									<td width="35%"><Select name=txtCreatinineST >
											<Option <% If objRS("CreatinineST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CreatinineST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("CreatinineST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("CreatinineST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("CreatinineST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr ></tr>
								<tr>
									<td bgcolor="#dbdbdb">Total Serum Albumin</td>
									<td><input type=text name=txtAlbumin onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("Albumin")%>">g/dl</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtAlbuminST >
											<Option <% If objRS("AlbuminST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("AlbuminST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("AlbuminST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("AlbuminST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("AlbuminST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr ><td colspan="4"> <hr></td>
								</tr>
								<tr>
									<td bgcolor="#dbdbdb" colspan="2">Most Recent Pre-Transplant Lab Date:  <input type=text name=txtLabDate onBlur="validate_date(this,'Lab Date')" maxlength=10 size=10 value="<%=objRS("KPLabDate")%>"></td>
									<td colspan="2"> </td> </td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb">Creatinine clearance</td>
									<td><input type=text name=txtCrClear onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("CrClear")%>">ml/min</td>
									<td bgcolor="#dbdbdb">ST=</td>
									<td ><Select name=txtCrST >
											<Option <% If objRS("CrST")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CrST")="Missing" Then Response.Write "Selected"%>>Missing
											<Option <% If objRS("CrST")="Unknown" Then Response.Write "Selected"%>>Unknown
											<Option <% If objRS("CrST")="N/A" Then Response.Write "Selected"%>>N/A
											<Option <% If objRS("CrST")="Not Done" Then Response.Write "Selected"%>>Not Done
											</Select></td>
								</tr>
								<tr></tr>
								<tr>
									<td align="right" bgcolor="#dbdbdb" colspan="2">Creatinine clearance method:
									<Select name=txtCrClearMethod >
											<Option <% If objRS("CrClearMethod")="" Then Response.Write "Selected"%>>
											<Option <% If objRS("CrClearMethod")="Isotope" Then Response.Write "Selected"%>>Isotope
											<Option <% If objRS("CrClearMethod")="Measured Standard" Then Response.Write "Selected"%>>Measured Standard
											<Option <% If objRS("CrClearMethod")="Calculated" Then Response.Write "Selected"%>>Calculated
											</Select></td>
									<td colspan="2"></td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb">Calculated GFR Score</td>
									<td><input type=text name=txtGFRScore onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("GFRScore")%>">ml/min</td>
									<td></td>
									<td ></td>
								</tr>
								<tr></tr>
								<tr>
									<td bgcolor="#dbdbdb" align="right">C-Peptide </td>
									<td><input type=text name=txtCpep onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS("Cpep")%>"></td>
									<td bgcolor="#dbdbdb"> Date: </td>
									<td ><input type=text name=txtCpepDate onBlur="validate_date(this,'Lab Date')" maxlength=10 size=10 value="<%=objRS("CpepDate")%>"></td>
								</tr>

						</Table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset">
								<%End If%>
								</form></td>
						</tr>
					</table>

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing


' *******************************************************************************************************
' * Step3: Display the Lab data of a selected Donor from scroll bar
' *******************************************************************************************************
			ElseIf objRS2("PatientType")="Donor" Then
			If Request.Form("Action") = "Update" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from DonorLab where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

					Do While not objRS1.EOF

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE DonorLab SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LabDate = '"& Cstr(Request.Form("txtDate"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", CrClearMethod  = '"& Cstr(Request.Form("txtCrClearMethod"&objRS1("DonorLabID")))&"'"

					If Len(Request.Form("txtCrClear"&objRS1("DonorLabID")))=0 Then
						strSQL = strSQL & ", CrClear = Null"
					Else
						strSQL = strSQL & ", CrClear = "& CDbl(Request.Form("txtCrClear"&objRS1("DonorLabID")))
					End If
					strSQL = strSQL & ", SerumCr  = '"& Cstr(Request.Form("txtSerumCr"&objRS1("DonorLabID")))&"'"
                    strSQL = strSQL & ", SerumCr24  = '"& Cstr(Request.Form("txtSerumCr24"&objRS1("DonorLabID")))&"'"

					If Len(Request.Form("txtIotha"&objRS1("DonorLabID")))=0 Then
						strSQL = strSQL & ", Iotha = Null"
					Else
						strSQL = strSQL & ", Iotha = "& CDbl(Request.Form("txtIotha"&objRS1("DonorLabID")))
					End If

					strSQL = strSQL & ", UrPrResult  = '"& Cstr(Request.Form("txtUrPrResult"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", PrCrRatio  = '"& Cstr(Request.Form("txtPrCrRatio"&objRS1("DonorLabID")))&"'"

					strSQL = strSQL & ", UA  = '"& Cstr(Request.Form("txtUA"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", Microalb  = '"& Cstr(Request.Form("txtMicroalb"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", FastGlu  = '"& Cstr(Request.Form("txtFastGlu"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", OGTT  = '"& Cstr(Request.Form("txtOGTT"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", OGTT2  = '"& Cstr(Request.Form("txtOGTT2"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", OGTT3  = '"& Cstr(Request.Form("txtOGTT3"&objRS1("DonorLabID")))&"'"
					strSQL = strSQL & ", ClostTri  = '"& Cstr(Request.Form("txtClostTri"&objRS1("DonorLabID")))&"'"
                    strSQL = strSQL & ", Ca  = '"& Cstr(Request.Form("txtCa"&objRS1("DonorLabID")))&"'"
                    strSQL = strSQL & ", Citrate  = '"& Cstr(Request.Form("txtCitrate"&objRS1("DonorLabID")))&"'"
                    strSQL = strSQL & ", Oxalate  = '"& Cstr(Request.Form("txtOxalate"&objRS1("DonorLabID")))&"'"
                    strSQL = strSQL & ", Na  = '"& Cstr(Request.Form("txtNa"&objRS1("DonorLabID")))&"'"
                    strSQL = strSQL & ", UricAcid  = '"& Cstr(Request.Form("txtUricAcid"&objRS1("DonorLabID")))&"'"
                    strSQL = strSQL & ", Cre  = '"& Cstr(Request.Form("txtCre"&objRS1("DonorLabID")))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (DonorLabID =" &objRS1("DonorLabID")&") "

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

					If Len(Request.Form("txtNewDate"))>0 Then

						'Start building the SQL string
						strInsert = "Insert into DonorLab (ReferralID, LabDate"
						strValues = "Values (" &CStr(Request.QueryString("Referral")) & ", '" & Cstr(Request.Form("txtNewDate"))&"' "


						strInsert = strInsert & ", CrClearMethod"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCrClearMethod"))&"' "

						If Len(Request.Form("txtNewCrClear"))>0 Then
						strInsert = strInsert & ", CrClear"
						strValues = strValues &", " & CDbl(Request.Form("txtNewCrClear"))
						End If

						If Len(Request.Form("txtNewSerumCr"))>0 Then
						strInsert = strInsert & ", SerumCr"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSerumCr"))&"' "
						End If

						If Len(Request.Form("txtNewSerumCr24"))>0 Then
						strInsert = strInsert & ", SerumCr24"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewSerumCr24"))&"' "
						End If

						If Len(Request.Form("txtNewUrPrResult"))>0 Then
						strInsert = strInsert & ", UrPrResult"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUrPrResult"))&"' "
						End If

						If Len(Request.Form("txtNewPrCrRatio"))>0 Then
						strInsert = strInsert & ", PrCrRatio"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewPrCrRatio"))&"' "
						End If

						If Len(Request.Form("txtNewIotha"))>0 Then
						strInsert = strInsert & ", Iotha"
						strValues = strValues &", " & CDbl(Request.Form("txtNewIotha"))
						End If

						strInsert = strInsert & ", UA"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUA"))&"' "

						strInsert = strInsert & ", Microalb"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewMicroalb"))&"' "

						strInsert = strInsert & ", FastGlu"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewFastGlu"))&"' "

						strInsert = strInsert & ", OGTT"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOGTT"))&"' "

						strInsert = strInsert & ", OGTT2"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOGTT2"))&"' "

						strInsert = strInsert & ", OGTT3"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOGTT3"))&"' "

						strInsert = strInsert & ", ClostTri"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewClostTri"))&"' "

						strInsert = strInsert & ", Ca"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCa"))&"' "


						strInsert = strInsert & ", Citrate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCitrate"))&"' "

						strInsert = strInsert & ", Oxalate"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewOxalate"))&"' "

						strInsert = strInsert & ", Na"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewNa"))&"' "

						strInsert = strInsert & ", UricAcid"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewUricAcid"))&"' "

						strInsert = strInsert & ", Cre"
						strValues = strValues &", '" & Cstr(Request.Form("txtNewCre"))&"' "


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

					objRS1.Close
					Set objRS1 = Nothing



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
					%>

					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><form action="labData.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input type="hidden" name="Action" value="Update">
							</td>
							<td>Last updated: <%=objRS("LastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referred on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">

					<%Set objCmd4 = Server.CreateObject("ADODB.command")
					Set objParm4 = Server.CreateObject("ADODB.Parameter")
					Set objRS4 = Server.CreateObject("ADODB.recordset")

					Set objCmd4.ActiveConnection = oConn
					objCmd4.CommandText = "qDonorLab"
					objCmd4.CommandType = adCmdStoredProc

					objParm4.Name = "IDReferral"
					objParm4.Type = adInteger
					objParm4.Direction = adParamInput
					objParm4.Value = Request.QueryString("Referral")

					objCmd4.Parameters.Append objParm4

					Set objRS4 = objCmd4.Execute
					%>
					<font face="Arial Black">Labs</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb"  align="center">Lab Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb"  align="center">CrCl</td>
								<td bgcolor="#dbdbdb"  align="center">CrCl method</td>
								<td bgcolor="#dbdbdb"  align="center">24h Protein</td>
								<td bgcolor="#dbdbdb"  align="center">Stone Former</td>
								<td bgcolor="#dbdbdb"  align="center">Iothalamate</td>
								<td bgcolor="#dbdbdb"  align="center">Urinalysis</td>
								<td bgcolor="#dbdbdb"  align="center">Microalbumin</td>
								<td bgcolor="#dbdbdb"  align="center">Fasting glucose</td>
								<td bgcolor="#dbdbdb"  align="center">OGTT</td>
								<td bgcolor="#dbdbdb"  align="center">Clost-triglu</td>
								</tr>
							<tr><td align="center"><input type=text name=txtNewDate onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 ></td>
								<td align="center"><input type=text name=txtNewCrClear onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 >ml/min</td>
								<td align="center"><Select name=txtNewCrClearMethod>
											<option>
											<Option>Isotope
											<Option >Measured Standard
											<Option>Calculated
											</Select>
										</td>
								<td align="center"><input type=text name=txtNewSerumCr maxlength=7 size=5 >mg/dl
                                    <br /><input type=text name=txtNewSerumCr24 maxlength=7 size=5 >mg/24hr
									Pr-Cr Ratio<br /><input type=text name=txtNewPrCrRatio maxlength=7 size=5 >
								</td>
								<td align="center">Ca<input type=text name=txtNewCa maxlength=7 size=3 >
                                        <br />Citrate<input type=text name=txtNewCitrate maxlength=7 size=3 >
									    <br />Oxalate<input type=text name=txtNewOxalate maxlength=7 size=3 >
									    Na<input type=text name=txtNewNa maxlength=7 size=3 >
									    <br />Ur.Acid<input type=text name=txtNewUricAcid maxlength=7 size=3 >
									    Cre<input type=text name=txtNewCre maxlength=7 size=3 >
								</td>
								<td align="center"><input type=text name=txtNewIotha onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 >GFR</td>
								<td align="center"><Select name=txtNewUrPrResult>
											<option>
											<Option>Positive
											<Option >Negative
											<Option>Not Done
											<option>Unknown
											</Select>
									<input type=text name=txtNewUA maxlength=8 size=6 ></td>
								<td align="center"><input type=text name=txtNewMicroalb maxlength=8 size=6 ></td>
								<td align="center"><input type=text name=txtNewFastGlu maxlength=8 size=6 ></td>
								<td align="center">1hr <input type=text name=txtNewOGTT maxlength=8 size=6 >
											2hr<input type=text name=txtNewOGTT2 maxlength=8 size=6 >
											3hr<input type=text name=txtNewOGTT3 maxlength=8 size=6 >  </td>
								<td align="center"><input type=text name=txtNewClostTri maxlength=8 size=6 ></td>
							</tr>
							<%Do While not objRS4.EOF%>
							<tr><td align="center"><input type=text name="txtDate<%=objRS4("DonorLabID")%>" onBlur="validate_date(this,'Study Date')" maxlength=10 size=10 value="<%=objRS4("LabDate")%>"></td>
								<td align="center"><input type=text name="txtCrClear<%=objRS4("DonorLabID")%>" onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS4("CrClear")%>">ml/min</td>
								<td align="center"><Select name="txtCrClearMethod<%=objRS4("DonorLabID")%>">
											<option <% If objRS4("CrClearMethod")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("CrClearMethod")="Isotope" Then Response.Write "Selected"%>>Isotope
											<Option <% If objRS4("CrClearMethod")="Measured Standard" Then Response.Write "Selected"%>>Measured Standard
											<Option <% If objRS4("CrClearMethod")="Calculated" Then Response.Write "Selected"%>>Calculated
											</Select>
										</td>
								<td align="center"><input type=text name="txtSerumCr<%=objRS4("DonorLabID")%>" maxlength=7 size=5 value="<%=objRS4("SerumCr")%>">mg/dl
                                    <br /><input type=text name="txtSerumCr24<%=objRS4("DonorLabID")%>" maxlength=7 size=5 value="<%=objRS4("SerumCr24")%>">mg/24hr
									Pr-Cr Ratio<br /><input type=text name="txtPrCrRatio<%=objRS4("DonorLabID")%>" maxlength=7 size=5 value="<%=objRS4("PrCrRatio")%>">
                                </td>
								<td align="center">Ca<input type=text name="txtCa<%=objRS4("DonorLabID")%>" maxlength=7 size=3 value="<%=objRS4("Ca")%>">
                                        <br />Citrate<input type=text name="txtCitrate<%=objRS4("DonorLabID")%>" maxlength=7 size=3 value="<%=objRS4("Citrate")%>">
									    <br />Oxalate<input type=text name="txtOxalate<%=objRS4("DonorLabID")%>" maxlength=7 size=3 value="<%=objRS4("Oxalate")%>">
									    Na<input type=text name="txtNa<%=objRS4("DonorLabID")%>" maxlength=7 size=3 value="<%=objRS4("Na")%>">
									    <br />Ur.Acid<input type=text name="txtUricAcid<%=objRS4("DonorLabID")%>" maxlength=7 size=3 value="<%=objRS4("UricAcid")%>">
									    Cre<input type=text name="txtCre<%=objRS4("DonorLabID")%>" maxlength=7 size=3 value="<%=objRS4("Cre")%>">
								</td>
								<td align="center"><input type=text name="txtIotha<%=objRS4("DonorLabID")%>" onBlur="checkNumeric(this,0,1000000,'','.','');" maxlength=7 size=5 value="<%=objRS4("Iotha")%>">GFR</td>
								<td align="center"><Select name="txtUrPrResult<%=objRS4("DonorLabID")%>">
											<option <% If objRS4("UrPrResult")="" Then Response.Write "Selected"%>>
											<Option <% If objRS4("UrPrResult")="Positive" Then Response.Write "Selected"%>>Positive
											<Option <% If objRS4("UrPrResult")="Negative" Then Response.Write "Selected"%>>Negative
											<Option <% If objRS4("UrPrResult")="Not Done" Then Response.Write "Selected"%>>Not Done
											<option <% If objRS4("UrPrResult")="Unknown" Then Response.Write "Selected"%>>Unknown
											</Select>
											<input type=text name="txtUA<%=objRS4("DonorLabID")%>" maxlength=8 size=6 value="<%=objRS4("UA")%>"></td>
								<td align="center"> <input type=text name="txtMicroalb<%=objRS4("DonorLabID")%>" maxlength=8 size=6 value="<%=objRS4("Microalb")%>"></td>
								<td align="center"><input type=text name="txtFastGlu<%=objRS4("DonorLabID")%>" maxlength=8 size=6 value="<%=objRS4("FastGlu")%>"></td>
								<td align="center">1hr<input type=text name="txtOGTT<%=objRS4("DonorLabID")%>" maxlength=8 size=6 value="<%=objRS4("OGTT")%>">
												2hr<input type=text name="txtOGTT2<%=objRS4("DonorLabID")%>" maxlength=8 size=6 value="<%=objRS4("OGTT2")%>">
												3hr<input type=text name="txtOGTT3<%=objRS4("DonorLabID")%>" maxlength=8 size=6 value="<%=objRS4("OGTT3")%>"> </td>
								<td align="center"><input type=text name="txtClostTri<%=objRS4("DonorLabID")%>" maxlength=8 size=6 value="<%=objRS4("ClostTri")%>"></td>
							</tr>
							<%objRS4.MoveNext
							Loop%>
						</table>
						<%objRS4.Close
						Set objRS4 = Nothing
						Set objParm4 = Nothing
						Set objCmd4 = Nothing
						%>
						<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr>
							<td>
								<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save">
								<Input Type="reset" Value="Reset" id=reset1 name=reset1>
								<%End If%>
								</form></td>

						</tr>
					</table>




				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing


		End If

		objRS2.Close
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

