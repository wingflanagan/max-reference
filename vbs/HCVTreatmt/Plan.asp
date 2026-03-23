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

function formvalidation(thisform)
		{
		with (thisform)
		{
		var svr12 = thisform.txtSVR12Date.value
		var svr12predicted = thisform.txtPredictSVR12.value

		if (svr12.date > svr12predicted.date){
		alert("SVR12 Date cannot exceed the predicted date")
		}

		}
		}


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
					Dim objRS5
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
					Dim nextRecord
					nextRecord = 0
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim sql
					Dim adInteger
					Dim adParamInput
					Dim MRN
					Dim maxnum
					maxnum = ""
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim conn_mind
					Dim conn_mindh
					Dim adVarChar
					dim adDate
					dim result
					dim MindRS
					dim MindRS1

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")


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

					MRN = "U" & Replace(objRS2("HospitalNum"),"-","")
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
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
			<%


' *******************************************************************************************************
' * Step1: Display the Dialysis data of a selected patient
' *******************************************************************************************************



			If Request.Form("Action") = "Update" Then


					If Len(Request.Form("txtInitialDate"))>0 then
					    'Set required variables
				        adCmdText = 1

				        Dim MindGenotype
				        MindGenotype=""
				        Set objRS3 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE  note_no=0 AND vw_lab_result_mcode.mcode ='HCPCGR' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")

	                    If not objRS3.EOF then
	                         MindGenotype=Left(objRS3("lab_result_txt"),5)
	                    End If

	                    objRS3.Close
                        Set objRS3 = Nothing

                        Dim CalculCr
                        CalculCr=""
                        Dim CalculBil
                        CalculBil=""
                        Dim CalculINR
                        CalculINR=""
                        Dim Meld


                        Set objRS3 = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE  test_mcode ='CRE' and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")

                        If not objRS3.EOF then
                                If objRS3("result")<1 then
					            CalculCr=1
					            ElseIf objRS3("result")>4 then
					            CalculCr=4
					            Elseif IsNumeric(objRS3("result"))then
					            CalculCr=Round(objRS3("result"),1)
					            End if
					    End If

					    objRS3.Close
                        Set objRS3 = Nothing

                        Set objRS3 = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE  test_mcode = 'BIL' and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")

					    If not objRS3.EOF then
					            If objRS3("result")<1 then
					            CalculBil=1
					            Elseif IsNumeric(objRS3("result"))then
					            CalculBil=Round(objRS3("result"),1)
					            End if
					    End If

					    objRS3.Close
                        Set objRS3 = Nothing

                        Set objRS3 = conn_mind.Execute("SELECT code=Trim(test_mcode),result,spec_recv_dttm, result_status, collect_dttm, ref_range FROM vw_lab_batt_result_mcode WHERE  test_mcode = 'PROINR' and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' order by collect_dttm desc")

                        If not objRS3.EOF then
					            If objRS3("result")<1 then
					            CalculINR=1
					            Elseif IsNumeric(objRS3("result"))then
					            CalculINR=Round(objRS3("result"),1)
					            End if
					    End If

					    objRS3.Close
                        Set objRS3 = Nothing

					    If len(CalculCr)>0 and Len(CalculBil)>0 and Len(CalculINR)>0 then
					            Meld=CLng((0.957*Log(CalculCr) + 0.378*Log(CalculBil) + 1.120*Log(CalculINR)+0.643)*10)
					            If Meld>40 then
					            Meld = CLng(40)
					            End IF
					    Else
					    Meld=""
					    End If


					    'Start building the SQL string
					    strInsert = "Insert into max_adm.HCVTreatmt (PatientID, InitialDate, ProviderID, TreatmtStatus,Genotype,MELDScore , Comments"
					    strValues = "Values ('" &CStr(Request.QueryString("ID")) & "', '" &CStr(Request.Form("txtInitialDate")) & "', '" &CStr(Request.Form("txtProviderID")) & "' , '" &CStr(Request.Form("txtTreatmtStatus")) & "' ,'"&CStr(Replace(MindGenotype," ",""))&"' ,'"&CStr(Meld)&"' , '" &Cstr(newstr(Request.Form("txtComments"))) & "'   "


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


				Else


					'Set required variables
					adCmdText = 1

					'Start building the SQL string to update max_adm.HCVTreatmt table
					strSQL = "UPDATE max_adm.HCVTreatmt SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", TreatmtType = '"& Cstr(Request.Form("txtTreatmtType")) & "'"
					strSQL = strSQL & ", TreatmtStatus = '"& Cstr(Request.Form("txtTreatmtStatus")) & "'"
					strSQL = strSQL & ", ProviderID = '"& Cstr(Request.Form("txtProviderID")) & "'"
					strSQL = strSQL & ", RxID = '"& Cstr(Request.Form("txtRxID")) & "'"
					strSQL = strSQL & ", ProtocolMed1 = '"& Cstr(Request.Form("txtProtocolMed1")) & "'"
					strSQL = strSQL & ", ProtocolMed2 = '"& Cstr(Request.Form("txtProtocolMed2")) & "'"
					strSQL = strSQL & ", ProtocolMed3 = '"& Cstr(Request.Form("txtProtocolMed3")) & "'"
					strSQL = strSQL & ", ProtocolMed4 = '"& Cstr(Request.Form("txtProtocolMed4")) & "'"
					strSQL = strSQL & ", ProtocolMed5 = '"& Cstr(Request.Form("txtProtocolMed5")) & "'"
					strSQL = strSQL & ", Genotype = '"& Cstr(Request.Form("txtGenotype")) & "'"
					strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					strSQL = strSQL & ", PtCommunication = '"& Cstr(newstr(Request.Form("txtPtCommunication"))) & "'"
					If Len(Request.Form("txtKgWeight"))=0 Then
						strSQL = strSQL & ", kgWeight = Null"
					Else
						strSQL = strSQL & ", kgWeight = "& CDbl(Request.Form("txtKgWeight"))
				    End If
				    If Len(Request.Form("txtInsSubmitDate"))=0 Then
						strSQL = strSQL & ", InsSubmitDate = Null"
					Else
						strSQL = strSQL & ", InsSubmitDate = '"& Cstr(Request.Form("txtInsSubmitDate")) & "'"
				    End If
				    If Len(Request.Form("txtInsApprovedDate"))=0 Then
						strSQL = strSQL & ", InsApprovedDate = Null"
					Else
						strSQL = strSQL & ", InsApprovedDate = '"& Cstr(Request.Form("txtInsApprovedDate")) & "'"
				    End If
				    strSQL = strSQL & ", BHCG = '"& Cstr(newstr(Request.Form("txtBHCG"))) & "'"
					strSQL = strSQL & ", PreviousTreatmt = '"& Cstr(newstr(Request.Form("txtPreviousTreatmt"))) & "'"
					strSQL = strSQL & ", HCC = '"& Cstr(newstr(Request.Form("txtHCC"))) & "'"
					strSQL = strSQL & ", DecreasedGFR = '"& Cstr(Request.Form("txtDecreasedGFR")) & "'"
					strSQL = strSQL & ", GFR = '"& Cstr(newstr(Request.Form("txtGFR"))) & "'"
					strSQL = strSQL & ", PreviousResponse = '"& Cstr(newstr(Request.Form("txtPreviousResponse"))) & "'"
					strSQL = strSQL & ", Fibrosis = '"& Cstr(newstr(Request.Form("txtFibrosis"))) & "'"
					strSQL = strSQL & ", Cirrhosis = '"& Cstr(newstr(Request.Form("txtCirrhosis"))) & "'"
					strSQL = strSQL & ", HBVcAb = '"& Cstr(newstr(Request.Form("txtHBVcAb"))) & "'"

					If  Len(Request.Form("txtCTPScore"))=0 Then
					strSQL = strSQL & ", CTPScore = Null"
					Else
					strSQL = strSQL & ", CTPScore =  "& CLng(Request.Form("txtCTPScore"))
					end If
					If  Len(Request.Form("txtMELDScore"))=0 Then
					strSQL = strSQL & ", MELDScore = Null"
					Else
					strSQL = strSQL & ", MELDScore =  "& CLng(Request.Form("txtMELDScore"))
					end If
					If  Len(Request.Form("txtExpectedLOT"))=0 Then
					strSQL = strSQL & ", ExpectedLOT = Null"
					Else
					strSQL = strSQL & ", ExpectedLOT =  "& CLng(Request.Form("txtExpectedLOT"))
					end If
					strSQL = strSQL & ", LOTComments = '"& Cstr(newstr(Request.Form("txtLOTComments"))) & "'"

					strSQL = strSQL & ", ReasonTerminated = '"& Cstr(newstr(Request.Form("txtReasonTerminated"))) & "'"
					strSQL = strSQL & ", ReasonTerminatedComment = '"& Cstr(newstr(Request.Form("txtReasonTerminatedComment"))) & "'"
					If Len(Request.Form("txtSOTDate"))=0 Then
						strSQL = strSQL & ", SOTDate = Null"
					Else
					strSQL = strSQL & ", SOTDate = '"& Cstr(Request.Form("txtSOTDate")) & "'"
					End If

					If Len(Request.Form("txtWeek4"))=0 Then
						strSQL = strSQL & ", Week4 = Null"
					Else
					strSQL = strSQL & ", Week4 = '"& Cstr(Request.Form("txtWeek4")) & "'"
					End If

					If Len(Request.Form("txtWeek8"))=0 Then
						strSQL = strSQL & ", Week8 = Null"
					Else
					strSQL = strSQL & ", Week8 = '"& Cstr(Request.Form("txtWeek8")) & "'"
					End If

					If Len(Request.Form("txtWeek12"))=0 Then
						strSQL = strSQL & ", Week12 = Null"
					Else
					strSQL = strSQL & ", Week12  = '"& Cstr(Request.Form("txtWeek12")) & "'"
					End If

					If Len(Request.Form("txtWeek16"))=0 Then
						strSQL = strSQL & ", Week16 = Null"
					Else
					strSQL = strSQL & ", Week16  = '"& Cstr(Request.Form("txtWeek16")) & "'"
					End If

					If Len(Request.Form("txtWeek32"))=0 Then
						strSQL = strSQL & ", Week32 = Null"
					Else
					strSQL = strSQL & ", Week32  = '"& Cstr(Request.Form("txtWeek32")) & "'"
					End If

					If Len(Request.Form("txtWeek20"))=0 Then
						strSQL = strSQL & ", Week20 = Null"
					Else
					strSQL = strSQL & ", Week20  = '"& Cstr(Request.Form("txtWeek20")) & "'"
					End If

					If Len(Request.Form("txtWeek28"))=0 Then
						strSQL = strSQL & ", Week28 = Null"
					Else
					strSQL = strSQL & ", Week28  = '"& Cstr(Request.Form("txtWeek28")) & "'"
					End If

					If Len(Request.Form("txtWeek24"))=0 Then
						strSQL = strSQL & ", Week24 = Null"
					Else
					strSQL = strSQL & ", Week24 = '"& Cstr(Request.Form("txtWeek24")) & "'"
					End If

					If Len(Request.Form("txtWeek36"))=0 Then
						strSQL = strSQL & ", Week36 = Null"
					Else
					strSQL = strSQL & ", Week36 = '"& Cstr(Request.Form("txtWeek36")) & "'"
					End If


					If Len(Request.Form("txtWeek48"))=0 Then
						strSQL = strSQL & ", Week48 = Null"
					Else
					strSQL = strSQL & ", Week48 = '"& Cstr(Request.Form("txtWeek48")) & "'"
					End If

					If Len(Request.Form("txtWeek2"))=0 Then
						strSQL = strSQL & ", Week2 = Null"
					Else
					strSQL = strSQL & ", Week2 = '"& Cstr(Request.Form("txtWeek2")) & "'"
					End If

					If Len(Request.Form("txtWeek6"))=0 Then
						strSQL = strSQL & ", Week6 = Null"
					Else
					strSQL = strSQL & ", Week6 = '"& Cstr(Request.Form("txtWeek6")) & "'"
					End If

					If Len(Request.Form("txtweek10"))=0 Then
						strSQL = strSQL & ", week10 = Null"
					Else
					strSQL = strSQL & ", week10 = '"& Cstr(Request.Form("txtweek10")) & "'"
					End If

					If Len(Request.Form("txtweek18"))=0 Then
						strSQL = strSQL & ", week18 = Null"
					Else
					strSQL = strSQL & ", week18 = '"& Cstr(Request.Form("txtweek18")) & "'"
					End If

					If Len(Request.Form("txtEOTDate"))=0 Then
						strSQL = strSQL & ", EOTDate = Null"
					Else
					strSQL = strSQL & ", EOTDate = '"& Cstr(Request.Form("txtEOTDate")) & "'"
					End If

					If Len(Request.Form("txtEOTPredictDate"))=0 Then
						strSQL = strSQL & ", EOTPredictDate = Null"
					Else
					strSQL = strSQL & ", EOTPredictDate = '"& Cstr(Request.Form("txtEOTPredictDate")) & "'"
					End If

					If Len(Request.Form("txtSVRDate"))=0 Then
						strSQL = strSQL & ", SVRDate = Null"
					Else
					strSQL = strSQL & ", SVRDate = '"& Cstr(Request.Form("txtSVRDate")) & "'"
					End If

					If Len(Request.Form("txtSVR12Date"))=0 Then
						strSQL = strSQL & ", SVR12Date = Null"
					Else
					strSQL = strSQL & ", SVR12Date = '"& Cstr(Request.Form("txtSVR12Date")) & "'"
					End If

					If Len(Request.Form("txtPreTreatVLDate"))=0 Then
						strSQL = strSQL & ", PreTreatVLDate = Null"
					Else
					strSQL = strSQL & ", PreTreatVLDate = '"& Cstr(Request.Form("txtPreTreatVLDate")) & "'"
					End If


					    strSQL = strSQL & ", PreTreatVL = '"& Cstr(Request.Form("txtPreTreatVL"))& "'"


					    strSQL = strSQL & ", StartTreatVL = '"& Cstr(Request.Form("txtStartTreatVL"))& "'"


					    strSQL = strSQL & ", Week4VL = '"& Cstr(Request.Form("txtWeek4VL"))& "'"
						strSQL = strSQL & ", Week8VL = '"& Cstr(Request.Form("txtWeek8VL"))& "'"
						strSQL = strSQL & ", Week12VL = '"& Cstr(Request.Form("txtWeek12VL"))& "'"
						strSQL = strSQL & ", Week16VL = '"& Cstr(Request.Form("txtWeek16VL"))& "'"
						strSQL = strSQL & ", Week20VL = '"& Cstr(Request.Form("txtWeek20VL"))& "'"
						strSQL = strSQL & ", Week28VL = '"& Cstr(Request.Form("txtWeek28VL"))& "'"
						strSQL = strSQL & ", Week32VL = '"& Cstr(Request.Form("txtWeek32VL"))& "'"
						strSQL = strSQL & ", Week24VL = '"& Cstr(Request.Form("txtWeek24VL"))& "'"
					    strSQL = strSQL & ", Week36VL = '"& Cstr(Request.Form("txtWeek36VL"))& "'"
					    strSQL = strSQL & ", Week48VL = '"& Cstr(Request.Form("txtWeek48VL"))& "'"
					    strSQL = strSQL & ", Week2VL = '"& Cstr(Request.Form("txtWeek2VL"))& "'"
					    strSQL = strSQL & ", Week6VL = '"& Cstr(Request.Form("txtWeek6VL"))& "'"
					    strSQL = strSQL & ", Week10VL = '"& Cstr(Request.Form("txtWeek10VL"))& "'"
					    strSQL = strSQL & ", Week18VL = '"& Cstr(Request.Form("txtWeek18VL"))& "'"
					    strSQL = strSQL & ", EndTreatVL = '"& Cstr(Request.Form("txtEndTreatVL"))& "'"

					    strSQL = strSQL & ", SVRVL = '"& Cstr(Request.Form("txtSVRVL"))& "'"
					    strSQL = strSQL & ", SVR12VL = '"& Cstr(Request.Form("txtSVR12VL"))& "'"

                        strSQL = strSQL & ", PreTreatVisitWith = '"& Cstr(Request.Form("txtPreTreatVisitWith"))& "'"
						strSQL = strSQL & ", Week2VisitWith = '"& Cstr(Request.Form("txtWeek2VisitWith"))& "'"
						strSQL = strSQL & ", Week4VisitWith = '"& Cstr(Request.Form("txtWeek4VisitWith"))& "'"
						strSQL = strSQL & ", Week8VisitWith = '"& Cstr(Request.Form("txtWeek8VisitWith"))& "'"
						strSQL = strSQL & ", Week12VisitWith = '"& Cstr(Request.Form("txtWeek12VisitWith"))& "'"
						strSQL = strSQL & ", Week16VisitWith = '"& Cstr(Request.Form("txtWeek16VisitWith"))& "'"
						strSQL = strSQL & ", Week20VisitWith = '"& Cstr(Request.Form("txtWeek20VisitWith"))& "'"
						strSQL = strSQL & ", Week28VisitWith = '"& Cstr(Request.Form("txtWeek28VisitWith"))& "'"
						strSQL = strSQL & ", Week32VisitWith = '"& Cstr(Request.Form("txtWeek32VisitWith"))& "'"
						strSQL = strSQL & ", Week24VisitWith = '"& Cstr(Request.Form("txtWeek24VisitWith"))& "'"
					    strSQL = strSQL & ", Week36VisitWith = '"& Cstr(Request.Form("txtWeek36VisitWith"))& "'"
					    strSQL = strSQL & ", Week48VisitWith = '"& Cstr(Request.Form("txtWeek48VisitWith"))& "'"
					    strSQL = strSQL & ", Week6VisitWith = '"& Cstr(Request.Form("txtWeek6VisitWith"))& "'"
					    strSQL = strSQL & ", Week10VisitWith = '"& Cstr(Request.Form("txtWeek10VisitWith"))& "'"
					    strSQL = strSQL & ", Week18VisitWith = '"& Cstr(Request.Form("txtWeek18VisitWith"))& "'"
					    strSQL = strSQL & ", SVRVisitWith = '"& Cstr(Request.Form("txtSVRVisitWith"))& "'"
					    strSQL = strSQL & ", SVR12VisitWith = '"& Cstr(Request.Form("txtSVR12VisitWith"))& "'"

					    strSQL = strSQL & ", PreTreatLabs = '"& Cstr(Request.Form("txtPreTreatLabs"))& "'"
						strSQL = strSQL & ", Week2Labs = '"& Cstr(Request.Form("txtWeek2Labs"))& "'"
						strSQL = strSQL & ", Week4Labs = '"& Cstr(Request.Form("txtWeek4Labs"))& "'"
						strSQL = strSQL & ", Week8Labs = '"& Cstr(Request.Form("txtWeek8Labs"))& "'"
						strSQL = strSQL & ", Week12Labs = '"& Cstr(Request.Form("txtWeek12Labs"))& "'"
						strSQL = strSQL & ", Week16Labs = '"& Cstr(Request.Form("txtWeek16Labs"))& "'"
						strSQL = strSQL & ", Week20Labs = '"& Cstr(Request.Form("txtWeek20Labs"))& "'"
						strSQL = strSQL & ", Week28Labs = '"& Cstr(Request.Form("txtWeek28Labs"))& "'"
						strSQL = strSQL & ", Week32Labs = '"& Cstr(Request.Form("txtWeek32Labs"))& "'"
						strSQL = strSQL & ", Week24Labs = '"& Cstr(Request.Form("txtWeek24Labs"))& "'"
					    strSQL = strSQL & ", Week36Labs = '"& Cstr(Request.Form("txtWeek36Labs"))& "'"
					    strSQL = strSQL & ", Week48Labs = '"& Cstr(Request.Form("txtWeek48Labs"))& "'"
					    strSQL = strSQL & ", Week6Labs = '"& Cstr(Request.Form("txtWeek6Labs"))& "'"
					    strSQL = strSQL & ", Week10Labs = '"& Cstr(Request.Form("txtWeek10Labs"))& "'"
					    strSQL = strSQL & ", Week18Labs = '"& Cstr(Request.Form("txtWeek18Labs"))& "'"
					    strSQL = strSQL & ", SVRLabs = '"& Cstr(Request.Form("txtSVRLabs"))& "'"
					    strSQL = strSQL & ", SVR12Labs = '"& Cstr(Request.Form("txtSVR12Labs"))& "'"

					If Len(Request.Form("txtTerminatedDate"))=0 Then
						strSQL = strSQL & ", TerminatedDate = Null"
					Else
					strSQL = strSQL & ", TerminatedDate = '"& Cstr(Request.Form("txtTerminatedDate")) & "'"
					End If


					'Set the Where clause
					strSQL = strSQL & " Where (HCVID =" &Request.Form("txtHCVID")&") "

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

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from max_adm.HCVTreatScreens where (HCVID =" & Request.Form("txtHCVID")&")", oConn, 1, 3

				    Do While not objRS1.EOF
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.HCVTreatScreens SET "

					'Add the value to the SQL string
					strSQL = strSQL & "HCVID = "& Cstr(Request.Form("txtHCVID")) & ""

					If Len(Request.Form("txtDueDate"&objRS1("ScreenID")))=0 Then
						strSQL = strSQL & ", DueDate = Null"
					Else
					strSQL = strSQL & ", DueDate = '"& Cstr(Request.Form("txtDueDate"&objRS1("ScreenID"))) & "'"
					End If

					If Len(Request.Form("txtScreenDate"&objRS1("ScreenID")))=0 Then
						strSQL = strSQL & ", ScreenDate = Null"
					Else
					strSQL = strSQL & ", ScreenDate = '"& Cstr(Request.Form("txtScreenDate"&objRS1("ScreenID"))) & "'"
					End If

					strSQL = strSQL & ", DueWeeks = '"& Cstr(Request.Form("txtDueWeeks"&objRS1("ScreenID")))&"'"
					strSQL = strSQL & ", ScreenTest = '"& Cstr(newstr(Request.Form("txtScreenTest"&objRS1("ScreenID"))))&"'"
					strSQL = strSQL & ", Findings = '"& Cstr(newstr(Request.Form("txtFindings"&objRS1("ScreenID"))))&"'"

					'Set the Where clause
					strSQL = strSQL & " Where (ScreenID =" & objRS1("ScreenID")&") "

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

					If Len(Request.Form("txtNewDueDate"))>0 or Len(Request.Form("txtNewScreenDate"))>0 then
					            'Start building the SQL string
							strInsert = "Insert into max_adm.HCVTreatScreens (HCVID"
							strValues = "Values (" &CStr(Request.Form("txtHCVID")) & " "

							If Len(Request.Form("txtNewScreenDate"))>0 then
							strInsert = strInsert & ", ScreenDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewScreenDate"))&"' "
                            End If

                            If Len(Request.Form("txtNewDueDate"))>0 then
							strInsert = strInsert & ", DueDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewDueDate"))&"' "
                            End If

							strInsert = strInsert & ", DueWeeks"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewDueWeeks"))&"' "
							strInsert = strInsert & ", ScreenTest"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewScreenTest")))&"' "
							strInsert = strInsert & ", Findings"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewFindings")))&"' "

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

				End If

                    if  Len(Request.Form("txtHCVID"))>0 then
                    Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qHCVTreatmtList Where (PatientID =" & Request.QueryString("ID")&") and HCVID =" &Request.Form("txtHCVID")&"  order by InitialDate desc", oConn, 1, 3
					Else
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qHCVTreatmtList Where (PatientID =" & Request.QueryString("ID")&")  order by InitialDate desc", oConn, 1, 3
					End If

					If objRS.EOF then%>

					<font face="Arial Black">History of HCV Treatment</font>
					<form action="plan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									                <input type="hidden" name="Action" value="Update">

						<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Treatment Referral Date<font color="Red">*</font></td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Treating Provider</td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Status</td>
							    <td bgcolor="#dbdbdb" align="center"><font size="-1"><b>Comments</td>
							</tr>
							<tr>
							     <td align="center"><input type=text name="txtInitialDate" onBlur="validate_date(this,'Initial Date')" maxlength=10 size=10 ></td>
							     <td><Select name=txtProviderID >
									                <Option >
									                <Option value = "768" >Lyou
									                <Option value = "118" >Rossiter

								                </Select> </td>
							     <td> <Select name="txtTreatmtStatus" ID="Select1">
									    <Option >
									    <Option >Awaiting SVR lab draw
									    <Option >Appeal
									    <Option >Approved needs appointment
									    <Option >Prior auth
									    <Option >Co-pay assist/Patient assist
									    <Option >On treatment
									    <Option >On hold
							            	</Select></td>
							     <td><textarea rows=3 cols=25 name=txtComments></textarea> </td>
							</tr>
						</Table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							<td><input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >

								</form></td>
						</tr>
					</table>




					<%Else
						 %>     <font face="Arial Black">HCV Patient Information</font>
						  <br>Treatment Referral Date: <%= objRS("InitialDate")%>
                                <form onsubmit="return formvalidation(this)"  action="plan.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									                <input type="hidden" name="Action" value="Update">

									<Table border=0 cellpadding="0" cellspacing="0" width="100%">
									   <tr>
									      <td bgcolor="#dbdbdb" width="20%">Treating Provider:  </td>
									       <td width="30%"><Select name=txtProviderID >
									                <Option <% If objRS("ProviderID")="" Then Response.Write "Selected"%>>
									                <Option value = "119" <% If objRS("ProviderID")="119" Then Response.Write "Selected"%>>Hawley
									                <Option value = "768" <% If objRS("ProviderID")="768" Then Response.Write "Selected"%>>Lyou
									                <Option value = "118" <% If objRS("ProviderID")="118" Then Response.Write "Selected"%>>Rossiter

								                </Select>  </td>

									      <td bgcolor="#dbdbdb" >Referral/Rx </td>

								            <td  colspan="2">
									           <Select name=txtRxID >
									                <Option <% If objRS("RxID")="" Then Response.Write "Selected"%>>
									                <Option value = "650" <% If objRS("RxID")="650" Then Response.Write "Selected"%>>Bambha
									                <Option value = "234" <% If objRS("RxID")="234" Then Response.Write "Selected"%>>Bhattacharya
									                <Option value = "649" <% If objRS("RxID")="649" Then Response.Write "Selected"%>>Biggins
									                <Option value = "68" <% If objRS("RxID")="68" Then Response.Write "Selected"%>>Carithers
									                <Option value = "473" <% If objRS("RxID")="473" Then Response.Write "Selected"%>>Cheng
									                <Option value = "119" <% If objRS("RxID")="119" Then Response.Write "Selected"%>>Hawley
									                <Option value = "267" <% If objRS("RxID")="267" Then Response.Write "Selected"%>>Landis
									                <Option value = "168" <% If objRS("RxID")="168" Then Response.Write "Selected"%>>Liou
									                <Option value = "768" <% If objRS("RxID")="768" Then Response.Write "Selected"%>>Lyou
									                <Option value = "118"  <% If objRS("RxID")="118" Then Response.Write "Selected"%>>Rossiter
									                <Option value = "694" <% If objRS("RxID")="694" Then Response.Write "Selected"%>>Vutien
									                <Option value = "240" <% If objRS("RxID")="240" Then Response.Write "Selected"%>>Yu
								                </Select> </td>
                                         </tr>
                                         <tr></tr>
                                         <tr>
                                         <td bgcolor="#dbdbdb">Type:</td>
                                         <td>
                                         <Select name="txtTreatmtType" ID="Select9">
									    <Option <% If objRS("TreatmtType")="" Then Response.Write "Selected"%>>
									    <Option <% If objRS("TreatmtType")="Post OLT" Then Response.Write "Selected"%>>Post OLT
									    <Option <% If objRS("TreatmtType")="Cirrhotic non transplant" Then Response.Write "Selected"%>>Cirrhotic non transplant
									    <Option <% If objRS("TreatmtType")="Cirrhotic pretransplant" Then Response.Write "Selected"%>>Cirrhotic pretransplant
									    <Option <% If objRS("TreatmtType")="Cryo" Then Response.Write "Selected"%>>Cryo
									    <Option <% If objRS("TreatmtType")="MPGN" Then Response.Write "Selected"%>>MPGN
							            <Option <% If objRS("TreatmtType")="Non cirrhotic" Then Response.Write "Selected"%>>Non cirrhotic
									    <Option <% If objRS("TreatmtType")="Pre kidney transplant" Then Response.Write "Selected"%>>Pre kidney transplant
							            <Option <% If objRS("TreatmtType")="Post kidney transplant" Then Response.Write "Selected"%>>Post kidney transplant
							            	</Select>
								        </td>
                                         <td bgcolor="#dbdbdb">Status:</td>
                                         <td>
                                         <Select name="txtTreatmtStatus" ID="Select10">
									    <Option <% If objRS("TreatmtStatus")="" Then Response.Write "Selected"%>>
									    <Option <% If objRS("TreatmtStatus")="Awaiting SVR lab draw" Then Response.Write "Selected"%>>Awaiting SVR lab draw
									    <Option <% If objRS("TreatmtStatus")="Appeal" Then Response.Write "Selected"%>>Appeal
									    <Option <% If objRS("TreatmtStatus")="Approved needs appointment" Then Response.Write "Selected"%>>Approved needs appointment
									    <Option <% If objRS("TreatmtStatus")="Prior auth" Then Response.Write "Selected"%>>Prior auth
									    <Option <% If objRS("TreatmtStatus")="Co-pay assist/Patient assist" Then Response.Write "Selected"%>>Co-pay assist/Patient assist
									    <Option <% If objRS("TreatmtStatus")="On treatment" Then Response.Write "Selected"%>>On treatment
									    <Option <% If objRS("TreatmtStatus")="On hold" Then Response.Write "Selected"%>>On hold
							            	</Select></td>
                                         <td></td>
                                         </tr>
                                         <tr>
                                            <td colspan="3"><b>Insurance Authorization:</b></td>
                                         </tr>
                                         <tr>
                                            <td colspan="2" bgcolor="#dbdbdb">Submitted Date</td>
                                            <td></td>
                                            <td  bgcolor="#dbdbdb">Approved Date</td>
                                            <td></td>
                                         </tr>
                                         <tr>
                                            <td colspan="2"><input type=text  name="txtInsSubmitDate" onBlur="validate_date(this,'Submitted Date')"  maxlength=10  size=12 value="<%=objRS("InsSubmitDate")%>"></td>
                                            <td></td>
                                            <td ><input type=text  name="txtInsApprovedDate" onBlur="validate_date(this,'Approved Date')"  maxlength=10  size=12 value="<%=objRS("InsApprovedDate")%>"></td>
                                            <td></td>
                                         </tr>
                                     </table>
                                     <b>Comment:</b><textarea rows=3 cols=75 name=txtComments><%=objRS("Comments")%></textarea>
                                      <br /><b>Patient Communication:</b><textarea rows=3 cols=75 name=txtPtCommunication><%=objRS("PtCommunication")%></textarea>
								<hr />
								        <font face="Arial Black">Medical Information</font><br /><br />
						                <Table border=0 cellpadding="0" cellspacing="0" width="100%">

						                <tr>
							                <td width="20%" bgcolor="#dbdbdb">Age:</td>
							                <td width="20%"><%=Left((datediff("d",objRS("DOB"),date())/365.25),2)%></td>
							                <td width="10%" bgcolor="#dbdbdb">Gender:</td>
							                <td width="15%"><%=objRS("Gender")%></td>
							                <td width="15%" bgcolor="#dbdbdb">If female, BHCG:</td>
							                <td width="20%"><input type=text name="txtBHCG" maxlength=50 size=10 value="<%=objRS("BHCG")%>" ID="Text1"></td>
						                </tr>
						                <tr></tr>
						                <tr>
						                    <td bgcolor="#dbdbdb">Weight:</td>
							                <td ><input type=text name="txtkgWeight" maxlength=50 size=7 value="<%=objRS("kgWeight")%>" ID="Text2">Kg</td>
							                <td bgcolor="#dbdbdb">Genotype:</td>
							                <td><Select name="txtGenotype" >
									                <Option <% If objRS("Genotype")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("Genotype")="1" Then Response.Write "Selected"%>>1
									                <Option <% If objRS("Genotype")="1a" Then Response.Write "Selected"%>>1a
									                <Option <% If objRS("Genotype")="1b" Then Response.Write "Selected"%>>1b
									                <Option <% If objRS("Genotype")="2" Then Response.Write "Selected"%>>2
									                <Option <% If objRS("Genotype")="3" Then Response.Write "Selected"%>>3
									                <Option <% If objRS("Genotype")="4" Then Response.Write "Selected"%>>4
									                <Option <% If objRS("Genotype")="5" Then Response.Write "Selected"%>>5
									                <Option <% If objRS("Genotype")="6" Then Response.Write "Selected"%>>6
								                </Select></td>

							                <td bgcolor="#dbdbdb">HCC:</td>
						                    <td><input type=radio name=txtHCC value="Yes" <% If objRS("HCC")="Yes" Then Response.Write "CHECKED"%>> Yes
							                	<input type=radio name=txtHCC value="No" <% If objRS("HCC")="No" Then Response.Write "CHECKED"%> > No</td>

                						</tr>
					                	<tr></tr>
						                <tr>
						                    <td bgcolor="#dbdbdb">Previous treatment:</td>
						                    <td><input type=radio name=txtPreviousTreatmt value="Yes" <% If objRS("PreviousTreatmt")="Yes" Then Response.Write "CHECKED"%>> Yes
							                	<input type=radio name=txtPreviousTreatmt value="No" <% If objRS("PreviousTreatmt")="No" Then Response.Write "CHECKED"%> > No</td>
						                    <td bgcolor="#dbdbdb">Response:</td>
						                    <td><Select name="txtPreviousResponse" >
									                <Option <% If objRS("PreviousResponse")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("PreviousResponse")="Relapser" Then Response.Write "Selected"%>>Relapser
									                <Option <% If objRS("PreviousResponse")="Non-responder" Then Response.Write "Selected"%>>Non-responder
									                <Option <% If objRS("PreviousResponse")="Partial responder" Then Response.Write "Selected"%>>Partial responder
								                </Select></td>
						                    <td bgcolor="#dbdbdb">Fibrosis:</td>
						                    <td><Select name="txtFibrosis" >
									                <Option <% If objRS("Fibrosis")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("Fibrosis")="Stage 1" Then Response.Write "Selected"%>>Stage 1
									                <Option <% If objRS("Fibrosis")="Stage 2" Then Response.Write "Selected"%>>Stage 2
									                <Option <% If objRS("Fibrosis")="Stage 3" Then Response.Write "Selected"%>>Stage 3
									                <Option <% If objRS("Fibrosis")="Stage 4" Then Response.Write "Selected"%>>Stage 4
									                <Option <% If objRS("Fibrosis")="Clinical cirrhosis" Then Response.Write "Selected"%>>Clinical cirrhosis
									                <Option <% If objRS("Fibrosis")="Unknown" Then Response.Write "Selected"%>>Unknown
								                </Select></td>
						                </tr>
						                <tr></tr>
						                <tr>
						                    <td bgcolor="#dbdbdb">CTP:</td>
						                    <td><Select name="txtCTPScore" >
									                <Option <% If objRS("CTPScore")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("CTPScore")="5" Then Response.Write "Selected"%>>5
									                <Option <% If objRS("CTPScore")="6" Then Response.Write "Selected"%>>6
									                <Option <% If objRS("CTPScore")="7" Then Response.Write "Selected"%>>7
									                <Option <% If objRS("CTPScore")="8" Then Response.Write "Selected"%>>8
									                <Option <% If objRS("CTPScore")="9" Then Response.Write "Selected"%>>9
									                <Option <% If objRS("CTPScore")="10" Then Response.Write "Selected"%>>10
								                </Select></td>
						                    <td bgcolor="#dbdbdb">MELD:</td>
						                    <td ><input type=text name="txtMELDScore"  size=10 value="<%=objRS("MELDScore")%>" ID="Text3"></td>
						                    <td bgcolor="#dbdbdb">Cirrhosis:</td>
						                    <td><Select name="txtCirrhosis" >
									                <Option <% If objRS("Cirrhosis")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("Cirrhosis")="Compensated" Then Response.Write "Selected"%>>Compensated
									                <Option <% If objRS("Cirrhosis")="Decompensated" Then Response.Write "Selected"%>>Decompensated
									                <Option <% If objRS("Cirrhosis")="Recompensated" Then Response.Write "Selected"%>>Recompensated
								                </Select></td>
						                </tr>
						                <tr></tr>
						                 <tr>
						                    <td bgcolor="#dbdbdb">Decreased GFR:</td>
						                    <td><input type=radio name=txtDecreasedGFR value="Yes" <% If objRS("DecreasedGFR")="Yes" Then Response.Write "CHECKED"%>> Yes
							                	<input type=radio name=txtDecreasedGFR value="No" <% If objRS("DecreasedGFR")="No" Then Response.Write "CHECKED"%> > No</td>
						                    <td colspan="2"><Select name="txtGFR" >
									                <Option <% If objRS("GFR")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("GFR")="GFR 30-49" Then Response.Write "Selected"%>>GFR 30-49
									                <Option <% If objRS("GFR")="GFR < 30" Then Response.Write "Selected"%>>GFR < 30
									                <Option <% If objRS("GFR")="HD/PD" Then Response.Write "Selected"%>>HD/PD
								                </Select></td>
								             <td></td>
								             <td></td>
						       			</table>
						<hr />

						<%	sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%'" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('BCAB')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

						Set MindRS = conn_mind.Execute(sql)
						Set MindRS1 = conn_mindh.Execute(sql)
									%>

						 <font face="Arial Black">Hepatitis B</font> &nbsp&nbsp&nbsp&nbsp&nbsp

								<%If not MindRS.EOF then %>
								    <%if Instr(MindRS("result_txt")," Reactive")>0  or Instr(MindRS("result_txt"),"Positive")>0 then response.write "<font color=red>"&MindRS("result_txt")&"</font>" else response.write MindRS("result_txt")%>
								    <%=" <i>(from "&MindRS("collect_dttm")&")</i>" %>

								<%elseif not MindRS1.EOF then %>
								    <%if Instr(MindRS1("result_txt")," Reactive")>0 or Instr(MindRS1("result_txt"),"Positive")>0 then response.write "<font color=red>"&MindRS1("result_txt")&"</font>" else response.write MindRS1("result_txt")%>
								    <%=" <i>(from "&MindRS1("collect_dttm")&")</i>" %>
								<%else %>
								<Select name="txtHBVcAb" >
									                <Option <% If objRS("HBVcAb")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("HBVcAb")="NEG" Then Response.Write "Selected"%>>NEG
									                <Option <% If objRS("HBVcAb")="POS" Then Response.Write "Selected"%>>POS
									                <Option <% If objRS("HBVcAb")="UNK" Then Response.Write "Selected"%>>UNK
								                </Select>
								<%end if %>

								<br /><br />

						<%MindRS.Close
							Set MindRS = Nothing
							MindRS1.Close
							Set MindRS1 = Nothing%>

						<hr />
						 <font face="Arial Black">HCC Screening</font><br /><br />

						    <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						    strSQL1 = "Select * from max_adm.HCVTreatScreens Where HCVID =" &objRS("HCVID") &"  order by DueDate, ScreenDate   "
						    objRS1.Open strSQL1, oConn,1 , 3 %>

						    <Table border=1 cellpadding="0" cellspacing="0" width="100%">
						             <tr><td bgcolor="#dbdbdb" align="center">Next due in<br />(from Test Date)</td>
						                <td  bgcolor="#dbdbdb" align="center">Due Date</td>
						                <td  bgcolor="#dbdbdb" align="center">Test Name</td>
						                <td bgcolor="#dbdbdb" align="center">Test Date</td>
						                <td bgcolor="#dbdbdb" align="center">Findings</td>
						             </tr>

						             <%dim LastScreenDate
						             LastScreenDate = ""
						             Do While not objRS1.EOF%>
						             <tr>
						             <%if len(LastScreenDate)>0 then %>
						             <TD align="center"><Select id="idDueWeeks<%=objRS1("ScreenID")%>" name="txtDueWeeks<%=objRS1("ScreenID")%>" onchange="ChangeDueDate('<%=LastScreenDate%>',<%=objRS1("ScreenID")%>)"  >
									 <%else %>
									 <TD align="center"><Select name="txtDueWeeks<%=objRS1("ScreenID")%>"  >
									 <%end if %>
											<Option value="" <% If objRS1("DueWeeks")="" Then Response.Write "Selected"%>>
											<Option value="4 weeks" <% If objRS1("DueWeeks")="4 weeks" Then Response.Write "Selected"%>>4 weeks
											<Option value="6 weeks" <% If objRS1("DueWeeks")="6 weeks" Then Response.Write "Selected"%>>6 weeks
											<Option value="12 weeks" <% If objRS1("DueWeeks")="12 weeks" Then Response.Write "Selected"%>>12 weeks
											<Option value="24 weeks" <% If objRS1("DueWeeks")="24 weeks" Then Response.Write "Selected"%>>24 weeks
											</Select>
						                <TD align="center"><input type=text id="idDueDate<%=objRS1("ScreenID")%>"  name="txtDueDate<%=objRS1("ScreenID")%>" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 value="<%=objRS1("DueDate")%>">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtScreenTest<%=objRS1("ScreenID")%>" maxlength=50  size=20 value="<%=objRS1("ScreenTest")%>">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtScreenDate<%=objRS1("ScreenID")%>" onBlur="validate_date(this,'Test Date')"  maxlength=10  size=9 value="<%=objRS1("ScreenDate")%>">&nbsp;</TD>
						                <TD align="center"><input type=text name="txtFindings<%=objRS1("ScreenID")%>" maxlength=1000  size=30 value="<%=objRS1("Findings")%>">&nbsp;</TD>
						             </tr>
						             <%LastScreenDate = objRS1("ScreenDate")
						             objRS1.MoveNext
							            Loop
							            %>

							           <tr>
							            <%if len(LastScreenDate)>0 then %>
							            <td align="center"><Select id="idNewDueWeeks" name="txtNewDueWeeks" onchange="PopulateDueDate('<%=LastScreenDate%>')" >
									    <%else %>
									    <td align="center"><Select id="Select2" name="txtNewDueWeeks"  >
									    <%end If %>
											<option value="">
											<Option value="4 weeks">4 weeks
											<Option value="6 weeks">6 weeks
											<Option value="12 weeks">12 weeks
											<Option value="24 weeks">24 weeks
											</Select></td>
						                <td align="center"><input type=text id="idNewDueDate" name="txtNewDueDate" onBlur="validate_date(this,'Due Date')"  maxlength=10  size=9 ></td>
						                <td align="center"><input type=text name="txtNewScreenTest" maxlength=50  size=20 ></td>
						                <td align="center"><input type=text name="txtNewScreenDate" onBlur="validate_date(this,'Test Date')" maxlength=10  size=9></td>
						                <td align="center"><input type=text name="txtNewFindings" maxlength=1000  size=30 ></TD>
						             </tr>
						    </Table>

						    <%	objRS1.Close
					        Set objRS1 = Nothing %>

						 <hr />
						  <font face="Arial Black">Treatment Information</font><br /><br />
						             <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						                <tr>
							                <td width="20%" bgcolor="#dbdbdb">Protocol Medications:</td>
							                 <td width="80%"><Select name="txtProtocolMed1" >
									                <Option <% If objRS("ProtocolMed1")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("ProtocolMed1")="Boceprevir" Then Response.Write "Selected"%>>Boceprevir
									                <Option <% If objRS("ProtocolMed1")="Daclatasvir" Then Response.Write "Selected"%>>Daclatasvir
									                <Option <% If objRS("ProtocolMed1")="Epclusa" Then Response.Write "Selected"%>>Epclusa
									                <Option <% If objRS("ProtocolMed1")="Harvoni" Then Response.Write "Selected"%>>Harvoni
									                <Option <% If objRS("ProtocolMed1")="Mavyret" Then Response.Write "Selected"%>>Mavyret
									                <Option <% If objRS("ProtocolMed1")="Peginterferon" Then Response.Write "Selected"%>>Peginterferon
									                <Option <% If objRS("ProtocolMed1")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
									                <Option <% If objRS("ProtocolMed1")="Simeprevir" Then Response.Write "Selected"%>>Simeprevir
									                <Option <% If objRS("ProtocolMed1")="Sofosbuvir" Then Response.Write "Selected"%>>Sofosbuvir
									                <Option <% If objRS("ProtocolMed1")="Technivie" Then Response.Write "Selected"%>>Technivie
									                <Option <% If objRS("ProtocolMed1")="Telaprevir" Then Response.Write "Selected"%>>Telaprevir
								                    <Option <% If objRS("ProtocolMed1")="Viekira Pak" Then Response.Write "Selected"%>>Viekira Pak
									                <Option <% If objRS("ProtocolMed1")="Vosevi" Then Response.Write "Selected"%>>Vosevi
									                <Option <% If objRS("ProtocolMed1")="Zepatier" Then Response.Write "Selected"%>>Zepatier
									                </Select>

								                <Select name="txtProtocolMed2" >
									                <Option <% If objRS("ProtocolMed2")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("ProtocolMed2")="Boceprevir" Then Response.Write "Selected"%>>Boceprevir
									                <Option <% If objRS("ProtocolMed2")="Daclatasvir" Then Response.Write "Selected"%>>Daclatasvir
									                <Option <% If objRS("ProtocolMed2")="Epclusa" Then Response.Write "Selected"%>>Epclusa
									                <Option <% If objRS("ProtocolMed2")="Harvoni" Then Response.Write "Selected"%>>Harvoni
									                <Option <% If objRS("ProtocolMed2")="Mavyret" Then Response.Write "Selected"%>>Mavyret
									                <Option <% If objRS("ProtocolMed2")="Peginterferon" Then Response.Write "Selected"%>>Peginterferon
									                <Option <% If objRS("ProtocolMed2")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
									                <Option <% If objRS("ProtocolMed2")="Simeprevir" Then Response.Write "Selected"%>>Simeprevir
									                <Option <% If objRS("ProtocolMed2")="Sofosbuvir" Then Response.Write "Selected"%>>Sofosbuvir
									                <Option <% If objRS("ProtocolMed2")="Technivie" Then Response.Write "Selected"%>>Technivie
									                <Option <% If objRS("ProtocolMed2")="Telaprevir" Then Response.Write "Selected"%>>Telaprevir
								                    <Option <% If objRS("ProtocolMed2")="Viekira Pak" Then Response.Write "Selected"%>>Viekira Pak
									                <Option <% If objRS("ProtocolMed2")="Vosevi" Then Response.Write "Selected"%>>Vosevi
									                <Option <% If objRS("ProtocolMed2")="Zepatier" Then Response.Write "Selected"%>>Zepatier

								                </Select>

								                <Select name="txtProtocolMed3" >
									                <Option <% If objRS("ProtocolMed3")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("ProtocolMed3")="Boceprevir" Then Response.Write "Selected"%>>Boceprevir
									               <Option <% If objRS("ProtocolMed3")="Daclatasvir" Then Response.Write "Selected"%>>Daclatasvir
									                 <Option <% If objRS("ProtocolMed3")="Epclusa" Then Response.Write "Selected"%>>Epclusa
									                <Option <% If objRS("ProtocolMed3")="Harvoni" Then Response.Write "Selected"%>>Harvoni
									                <Option <% If objRS("ProtocolMed3")="Mavyret" Then Response.Write "Selected"%>>Mavyret
									                <Option <% If objRS("ProtocolMed3")="Peginterferon" Then Response.Write "Selected"%>>Peginterferon
									                 <Option <% If objRS("ProtocolMed3")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
									                 <Option <% If objRS("ProtocolMed3")="Simeprevir" Then Response.Write "Selected"%>>Simeprevir
									                <Option <% If objRS("ProtocolMed3")="Sofosbuvir" Then Response.Write "Selected"%>>Sofosbuvir
									                <Option <% If objRS("ProtocolMed3")="Technivie" Then Response.Write "Selected"%>>Technivie
									                <Option <% If objRS("ProtocolMed3")="Telaprevir" Then Response.Write "Selected"%>>Telaprevir
								                     <Option <% If objRS("ProtocolMed3")="Viekira Pak" Then Response.Write "Selected"%>>Viekira Pak
									                 <Option <% If objRS("ProtocolMed3")="Vosevi" Then Response.Write "Selected"%>>Vosevi
									                <Option <% If objRS("ProtocolMed3")="Zepatier" Then Response.Write "Selected"%>>Zepatier
									                </Select>

								                <Select name="txtProtocolMed4" >
									                <Option <% If objRS("ProtocolMed4")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("ProtocolMed4")="Boceprevir" Then Response.Write "Selected"%>>Boceprevir
									                <Option <% If objRS("ProtocolMed4")="Daclatasvir" Then Response.Write "Selected"%>>Daclatasvir
									               <Option <% If objRS("ProtocolMed4")="Epclusa" Then Response.Write "Selected"%>>Epclusa
									                 <Option <% If objRS("ProtocolMed4")="Harvoni" Then Response.Write "Selected"%>>Harvoni
									                <Option <% If objRS("ProtocolMed4")="Mavyret" Then Response.Write "Selected"%>>Mavyret
									                <Option <% If objRS("ProtocolMed4")="Peginterferon" Then Response.Write "Selected"%>>Peginterferon
									                <Option <% If objRS("ProtocolMed4")="Ribavirin" Then Response.Write "Selected"%>>Ribavirin
									                <Option <% If objRS("ProtocolMed4")="Simeprevir" Then Response.Write "Selected"%>>Simeprevir
									                <Option <% If objRS("ProtocolMed4")="Sofosbuvir" Then Response.Write "Selected"%>>Sofosbuvir
									                <Option <% If objRS("ProtocolMed4")="Technivie" Then Response.Write "Selected"%>>Technivie
									                <Option <% If objRS("ProtocolMed4")="Telaprevir" Then Response.Write "Selected"%>>Telaprevir
								                <Option <% If objRS("ProtocolMed4")="Viekira Pak" Then Response.Write "Selected"%>>Viekira Pak
									               <Option <% If objRS("ProtocolMed4")="Vosevi" Then Response.Write "Selected"%>>Vosevi
									                <Option <% If objRS("ProtocolMed4")="Zepatier" Then Response.Write "Selected"%>>Zepatier
									                 </Select>

								                </td>
							                 </tr>
							                 <tr></tr>
							                 <tr>
							                    <td width="20%" bgcolor="#dbdbdb">Expected length of treatment:</td>
							                    <td>
							                     <Select name="txtExpectedLOT" >
									                <Option <% If objRS("ExpectedLOT")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("ExpectedLOT")="8" Then Response.Write "Selected"%>>8
									                <Option <% If objRS("ExpectedLOT")="12" Then Response.Write "Selected"%>>12
									                <Option <% If objRS("ExpectedLOT")="16" Then Response.Write "Selected"%>>16
									                <Option <% If objRS("ExpectedLOT")="24" Then Response.Write "Selected"%>>24
									                <Option <% If objRS("ExpectedLOT")="48" Then Response.Write "Selected"%>>48
									                </Select>weeks
							                    </td>
							                 </tr>
							                 <tr></tr>
							                 <tr>
							                     <td width="20%" bgcolor="#dbdbdb">Comments:</td>
							                    <td><textarea rows=3 cols=50 name=txtLOTComments><%=objRS("LOTComments")%></textarea> </td>
							                 </tr>
						               </Table>
						               <br />


						                <Table border=1 cellpadding="0" cellspacing="0" width="100%">
						                <tr>
							                <td width="40%" bgcolor="#dbdbdb"><b>Schedule</td>
							                <td align="center" width="20%"><i>Prediction</td>
							                <td  align="center" width="20%">Visit With</td>
							                <td  align="center" width="20%">Laboratory<br /><i>(leave blank if none scheduled)</i></td>
							                <td  align="center" width="20%">Actual</td>
							                <td  align="center" width="20%">Viral Load</td>
							                <td  align="center" width="20%"><i>Labs Results</i></td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Pre-treatment</td>
							                <td >&nbsp; </td>
							                 <td align="center"><Select name=txtPreTreatVisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("PreTreatVisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("PreTreatVisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("PreTreatVisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("PreTreatVisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("PreTreatVisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("PreTreatVisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("PreTreatVisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("PreTreatVisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("PreTreatVisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("PreTreatVisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("PreTreatVisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("PreTreatVisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("PreTreatVisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu

								                </Select></td>
								            <td align="center"><input type=text name="txtPreTreatLabs" value="<%=objRS("PreTreatLabs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtPreTreatVLDate" onBlur="validate_date(this,'PreTreatment Viral Load Date')" value="<%=objRS("PreTreatVLDate")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtPreTreatVL" value="<%=objRS("PreTreatVL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><input type=text value=""  size=30 ></td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Start of treatment</td>
							                <td >&nbsp; </td>
							                <td >&nbsp; </td>
							                <td >&nbsp; </td>
							                <td align="center"><input type=text name="txtSOTDate" onBlur="validate_date(this,'SOT Date')" value="<%=objRS("SOTDate")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtStartTreatVL" value="<%=objRS("StartTreatVL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td >&nbsp; </td>
							             </tr>

							              <%
							              set objRS1 = Server.CreateObject("ADODB.Recordset")
				                          Set objRS3 = Server.CreateObject("ADODB.Recordset")

				                                adVarChar = 200
					                            adInteger = 3
					                            adDate = 7


					                            'Our LabValue or result field
        				                            objRS3.Fields.Append "LabValue", adVarChar, 2000


					                            'Our LabDate field
        				                            objRS3.Fields.Append "LabDate", adDate, 50

					                            'Open the recordset
					                            objRS3.Open


                                             sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(isnull(t.lab_result_txt,'')),r.abn_flag,b.result_status,origin=i2.id_domain" & _
                                            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
                                            " LEFT JOIN lab_result_txt t" & _
                                            " ON r.pat_no = t.pat_no" & _
                                            " AND r.lab_result_seq = t.lab_result_seq" & _
                                            " AND t.lab_result_txt_order = 0" & _
                                            " AND t.note_no = 0," & _
                                            " mcode m" & _
                                            " WHERE i1.id = '" + MRN + "'" & _
                                            " AND i1.ent_id = i2.ent_id" & _
                                            " AND i2.id = b.pat_no" & _
                                            " AND b.pat_no = r.pat_no" & _
                                            " AND b.lab_batt_seq = r.lab_batt_seq" & _
                                            " AND r.test_mcode_seq = m.mcode_seq" & _
                                            " AND m.mcode in ('HCQNR')"


                						    Set mindRS = conn_mind.Execute(sql)
                                            Set mindRS1 = conn_mindh.Execute(sql)

						                   'Loop through the recordset MindRS1 adding each record to the objRS1
					                        Do While Not MindRS1.EOF
					                        If Len(MindRS1("result_txt"))>0 or Len(MindRS1("result"))>0 Then
				     	                                'Create a new row in our recordset
     					   		                            objRS3.AddNew
     					   		                            objRS3("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							                                objRS3("LabDate") = MindRS1("collect_dttm")
        						                            objRS3.Update


						                      End If
					                        MindRS1.MoveNext
					                        Loop

					                        MindRS1.Close
					                         Set MindRS1 = Nothing

					                        'Loop through the recordset MindRS adding each record to the objRS1
					                            Do While Not MindRS.EOF
					                            If Len(MindRS("result_txt"))>0 or Len(MindRS("result"))>0 Then

					                            'Create a new row in our recordset
     					   		                    objRS3.AddNew
     					   		                    objRS3("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							                        objRS3("LabDate") = MindRS("collect_dttm")
        						                    objRS3.Update

        						               End If
					                            MindRS.MoveNext
					                            Loop

					                            MindRS.Close
					                            Set MindRS = Nothing


					                                objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate>='"&DateAdd("ww",2, objRS("SOTDate"))&"' and LabNum =148  order by LabDate " , oConn, 1, 3


					                                'Loop through the recordset objRS1 adding each record to the objRS3
					                                Do While Not objRS1.EOF
					                                'Create a new row in our recordset
     					  	                                objRS3.AddNew
     					  	                                objRS3("LabValue") = objRS1("LabValue")
						                                    objRS3("LabDate") = objRS1("LabDate")
						                                    objRS3.Update

					                                objRS1.MoveNext
					                                Loop

                						            objRS1.Close
					                                Set objRS1 = Nothing

					                                objRS3.Sort = "LabDate "

							                %>


							              <tr>
							                <td bgcolor="#dbdbdb">Week 2</td>
							                <td align="center"><i><%=DateAdd("ww",2, objRS("SOTDate") ) %>&nbsp; </td>
							                <td align="center"><Select name=txtWeek2VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week2VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week2VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week2VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week2VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week2VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week2VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week2VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week2VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week2VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week2VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week2VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week2VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week2VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek2Labs" value="<%=objRS("Week2Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek2" onBlur="validate_date(this,'Week2 Date')" value="<%=objRS("Week2")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek2VL" value="<%=objRS("Week2VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",4, objRS("SOTDate"))
							                    If objRS3("LabDate")>= DateAdd("ww",2, objRS("SOTDate") ) then%>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
							                   If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 4</td>
							                <td align="center"><i><%=DateAdd("ww",4, objRS("SOTDate") ) %>&nbsp; </td>
							                <td align="center"><Select name=txtWeek4VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week4VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week4VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week4VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week4VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week4VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week4VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week4VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week4VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week4VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week4VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week4VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week4VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week4VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek4Labs" value="<%=objRS("Week4Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek4" onBlur="validate_date(this,'Week4 Date')" value="<%=objRS("Week4")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek4VL" value="<%=objRS("Week4VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",6, objRS("SOTDate"))%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",4, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							              <tr>
							                <td bgcolor="#dbdbdb">Week 6</td>
							                <td align="center"><i><%=DateAdd("ww",6, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek6VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week6VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week6VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week6VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week6VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week6VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week6VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week6VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week6VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week6VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week6VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week6VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week6VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week6VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek6Labs" value="<%=objRS("Week6Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek6" onBlur="validate_date(this,'Week6 Date')" value="<%=objRS("Week6")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek6VL" value="<%=objRS("Week6VL")%>" maxlength=10 size=5 >IU/ml</td>
							                 <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",8, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",6, objRS("SOTDate") ) then  %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							              <tr>
							                <td bgcolor="#dbdbdb">Week 8</td>
							                <td align="center"><i><%=DateAdd("ww",8, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek8VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week8VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week8VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week8VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week8VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week8VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week8VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week8VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week8VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week8VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week8VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week8VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week8VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week8VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek8Labs" value="<%=objRS("Week8Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek8" onBlur="validate_date(this,'Week8 Date')" value="<%=objRS("Week8")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek8VL" value="<%=objRS("Week8VL")%>" maxlength=10 size=5 >IU/ml</td>
							                 <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",10, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",8, objRS("SOTDate")) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>

							    <%If IsNull(objRS("ExpectedLOT")) then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 10</td>
							                <td align="center"><i><%=DateAdd("ww",10, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek10VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week10VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week10VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week10VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week10VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week10VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week10VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week10VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week10VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week10VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week10VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week10VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week10VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week10VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek10Labs" value="<%=objRS("Week10Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek10" onBlur="validate_date(this,'Week10 Date')" value="<%=objRS("Week10")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek10VL" value="<%=objRS("Week10VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",12, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",10, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>

							             <tr>
							                <td bgcolor="#dbdbdb">Week 12</td>
							                <td align="center"><i><%=DateAdd("ww",12, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek12VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week12VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week12VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week12VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week12VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week12VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week12VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week12VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week12VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week12VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week12VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week12VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week12VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week12VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek12Labs" value="<%=objRS("Week12Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek12" onBlur="validate_date(this,'Week12 Date')" value="<%=objRS("Week12")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek12VL" value="<%=objRS("Week12VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",16, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",12, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							      <%elseif  Cint(objRS("ExpectedLOT"))>10 then %>
							            <tr>
							                <td bgcolor="#dbdbdb">Week 10</td>
							                <td align="center"><i><%=DateAdd("ww",10, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek10VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week10VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week10VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week10VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week10VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week10VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week10VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week10VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week10VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week10VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week10VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week10VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week10VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week10VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek10Labs" value="<%=objRS("Week10Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek10" onBlur="validate_date(this,'Week10 Date')" value="<%=objRS("Week10")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek10VL" value="<%=objRS("Week10VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",12, objRS("SOTDate") )%>
							                    <%if objRS3("LabDate")>= DateAdd("ww",10, objRS("SOTDate") )  then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							            <tr>
							                <td bgcolor="#dbdbdb">Week 12</td>
							                <td align="center"><i><%=DateAdd("ww",12, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek12VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week12VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week12VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week12VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week12VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week12VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week12VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week12VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week12VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week12VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week12VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week12VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week12VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week12VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek12Labs" value="<%=objRS("Week12Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek12" onBlur="validate_date(this,'Week12 Date')" value="<%=objRS("Week12")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek12VL" value="<%=objRS("Week12VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",16, objRS("SOTDate"))%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",12, objRS("SOTDate")) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							      <%end if %>
							      <%If IsNull(objRS("ExpectedLOT")) then%>
							              <tr>
							                <td bgcolor="#dbdbdb">Week 16</td>
							                <td align="center"><i><%=DateAdd("ww",16, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek16VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week16VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week16VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week16VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week16VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week16VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week16VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week16VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week16VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week16VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week16VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week16VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week16VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week16VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek16Labs" value="<%=objRS("Week16Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek16" onBlur="validate_date(this,'Week16 Date')" value="<%=objRS("Week16")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek16VL" value="<%=objRS("Week16VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",18, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",16, objRS("SOTDate")) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							       <%elseif  Cint(objRS("ExpectedLOT"))>12 then %>
							              <tr>
							                <td bgcolor="#dbdbdb">Week 16</td>
							                <td align="center"><i><%=DateAdd("ww",16, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek16VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week16VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week16VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week16VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week16VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week16VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week16VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week16VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week16VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week16VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week16VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week16VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week16VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week16VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek16Labs" value="<%=objRS("Week16Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek16" onBlur="validate_date(this,'Week16 Date')" value="<%=objRS("Week16")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek16VL" value="<%=objRS("Week16VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",18, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",16, objRS("SOTDate")) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							       <%end if %>
							      <%If IsNull(objRS("ExpectedLOT")) then%>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 18</td>
							                <td align="center"><i><%=DateAdd("ww",18, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek18VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week18VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week18VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week18VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week18VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week18VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week18VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week18VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week18VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week18VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week18VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week18VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week18VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week18VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek18Labs" value="<%=objRS("Week18Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek18" onBlur="validate_date(this,'Week18 Date')" value="<%=objRS("Week18")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek18VL" value="<%=objRS("Week18VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",20, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",18, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 20</td>
							                <td align="center"><i><%=DateAdd("ww",20, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek20VisitWith >
									                <Option >
									               <Option value="Kiran Bambha" <% If objRS("Week20VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week20VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week20VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                 <Option value="Robert Carithers" <% If objRS("Week20VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week20VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week20VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week20VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week20VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week20VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week20VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week20VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week20VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week20VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek20Labs" value="<%=objRS("Week20Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek20" onBlur="validate_date(this,'Week20 Date')" value="<%=objRS("Week20")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek20VL" value="<%=objRS("Week20VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",24, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",20, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>

							             <tr>
							                <td bgcolor="#dbdbdb">Week 24</td>
							                <td align="center"><i><%=DateAdd("ww",24, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek24VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week24VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week24VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week24VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week24VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week24VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week24VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week24VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week24VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week24VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week24VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week24VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week24VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week24VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								             <td align="center"><input type=text name="txtWeek24Labs" value="<%=objRS("Week24Labs")%>" maxlength=500 size=30 ></td>
							                 <td align="center"><input type=text name="txtWeek24" onBlur="validate_date(this,'Week24 Date')" value="<%=objRS("Week24")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek24VL" value="<%=objRS("Week24VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",28, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",24, objRS("SOTDate") )  then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							         <%elseif Cint(objRS("ExpectedLOT"))>16 then %>
							                <tr>
							                <td bgcolor="#dbdbdb">Week 18</td>
							                <td align="center"><i><%=DateAdd("ww",18, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek18VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week18VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week18VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week18VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week18VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week18VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week18VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week18VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week18VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week18VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week18VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week18VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week18VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week18VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek18Labs" value="<%=objRS("Week18Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek18" onBlur="validate_date(this,'Week18 Date')" value="<%=objRS("Week18")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek18VL" value="<%=objRS("Week18VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",20, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",18, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							                <tr>
							                <td bgcolor="#dbdbdb">Week 20</td>
							                <td align="center"><i><%=DateAdd("ww",20, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek20VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week20VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week20VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week20VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week20VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week20VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week20VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week20VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week20VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week20VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week20VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week20VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week20VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week20VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek20Labs" value="<%=objRS("Week20Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek20" onBlur="validate_date(this,'Week20 Date')" value="<%=objRS("Week20")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek20VL" value="<%=objRS("Week20VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",24, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",20, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>

							             <tr>
							                <td bgcolor="#dbdbdb">Week 24</td>
							                <td align="center"><i><%=DateAdd("ww",24, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek24VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week24VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week24VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week24VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week24VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week24VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week24VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week24VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week24VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week24VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week24VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week24VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week24VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week24VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								             <td align="center"><input type=text name="txtWeek24Labs" value="<%=objRS("Week24Labs")%>" maxlength=500 size=30 ></td>
							                 <td align="center"><input type=text name="txtWeek24" onBlur="validate_date(this,'Week24 Date')" value="<%=objRS("Week24")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek24VL" value="<%=objRS("Week24VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",28, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",24, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>

							         <%end if %>
							      <%If IsNull(objRS("ExpectedLOT")) then %>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 28</td>
							                <td align="center"><i><%=DateAdd("ww",28, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek28VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week28VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week28VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week28VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week28VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week28VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week28VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week28VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week28VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week28VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week28VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week28VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week28VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week28VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek28Labs" value="<%=objRS("Week28Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek28" onBlur="validate_date(this,'Week28 Date')" value="<%=objRS("Week28")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek28VL" value="<%=objRS("Week28VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",32, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",28, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 32</td>
							                <td align="center"><i><%=DateAdd("ww",32, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek32VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week32VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week32VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week32VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week32VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week32VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week32VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week32VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week32VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week32VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week32VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week32VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week32VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week32VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek32Labs" value="<%=objRS("Week32Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek32" onBlur="validate_date(this,'Week32 Date')" value="<%=objRS("Week32")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek32VL" value="<%=objRS("Week32VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",36, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",32, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
							                    If  objRS3.EOF then Exit Do
							                    Loop
							                  %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 36</td>
							                <td align="center"><i><%=DateAdd("ww",36, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek36VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week36VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week36VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week36VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week36VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week36VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week36VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week36VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value="Charles Landis" <% If objRS("Week36VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week36VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week36VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week36VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week36VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek36Labs" value="<%=objRS("Week36Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek36" onBlur="validate_date(this,'Week36 Date')" value="<%=objRS("Week36")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek36VL" value="<%=objRS("Week36VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",48, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",36, objRS("SOTDate") )  then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 48</td>
							                <td align="center"><i><%=DateAdd("ww",48, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek48VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week48VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week48VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week48VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week48VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week48VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week48VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week48VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value="Charles Landis" <% If objRS("Week48VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week48VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week48VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week48VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week48VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek48Labs" value="<%=objRS("Week48Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek48" onBlur="validate_date(this,'Week48 Date')" value="<%=objRS("Week48")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek48VL" value="<%=objRS("Week48VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",52, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",48, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							    <%elseif Cint(objRS("ExpectedLOT"))>24 then %>
							            <tr>
							                <td bgcolor="#dbdbdb">Week 28</td>
							                <td align="center"><i><%=DateAdd("ww",28, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek28VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week28VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week28VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week28VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week28VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week28VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week28VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week28VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week28VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week28VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week28VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week28VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week28VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week28VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek28Labs" value="<%=objRS("Week28Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek28" onBlur="validate_date(this,'Week28 Date')" value="<%=objRS("Week28")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek28VL" value="<%=objRS("Week28VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",32, objRS("SOTDate") )%>
							                 <% If objRS3("LabDate")>= DateAdd("ww",28, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                    objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 32</td>
							                <td align="center"><i><%=DateAdd("ww",32, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek32VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week32VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week32VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week32VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week32VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									               <Option value="Rex Cheng" <% If objRS("Week32VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week32VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week32VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("Week32VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("Week32VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week32VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week32VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week32VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week32VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek32Labs" value="<%=objRS("Week32Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek32" onBlur="validate_date(this,'Week32 Date')" value="<%=objRS("Week32")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek32VL" value="<%=objRS("Week32VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",36, objRS("SOTDate") )%>
							                 <%if  objRS3("LabDate")>= DateAdd("ww",32, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
							                    If  objRS3.EOF then Exit Do
							                    Loop
							                  %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 36</td>
							                <td align="center"><i><%=DateAdd("ww",36, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek36VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("Week36VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week36VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week36VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("Week36VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week36VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week36VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week36VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value="Charles Landis" <% If objRS("Week36VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week36VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week36VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week36VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week36VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek36Labs" value="<%=objRS("Week36Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek36" onBlur="validate_date(this,'Week36 Date')" value="<%=objRS("Week36")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek36VL" value="<%=objRS("Week36VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",48, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",36, objRS("SOTDate") )  then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">Week 48</td>
							                <td align="center"><i><%=DateAdd("ww",48, objRS("SOTDate") ) %>&nbsp; </td>
							                 <td align="center"><Select name=txtWeek48VisitWith >
									                <Option >
									               <Option value="Kiran Bambha" <% If objRS("Week48VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("Week48VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("Week48VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									                <Option value="Robert Carithers" <% If objRS("Week48VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("Week48VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("Week48VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("Week48VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value="Charles Landis" <% If objRS("Week48VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("Week48VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("Week48VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("Week48VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("Week48VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtWeek48Labs" value="<%=objRS("Week48Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtWeek48" onBlur="validate_date(this,'Week48 Date')" value="<%=objRS("Week48")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtWeek48VL" value="<%=objRS("Week48VL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",52, objRS("SOTDate") )%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",48, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							    <%end if %>
							             <tr>
							                <td bgcolor="#dbdbdb">End of treatment</td>
							                <td align="center"><input type=text name="txtEOTPredictDate" onBlur="validate_date(this,'EOT Predicted Date')" value="<%=objRS("EOTPredictDate")%>" maxlength=10 size=10 >&nbsp; </td>
							                <td >&nbsp; </td>
							                <td >&nbsp; </td>
							                <td align="center"><input type=text name="txtEOTDate" onBlur="validate_date(this,'EOT Date')" value="<%=objRS("EOTDate")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtEndTreatVL" value="<%=objRS("EndTreatVL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",12, objRS("EOTDate"))%>
							                 <%if objRS3("LabDate")>= DateAdd("ww",52, objRS("SOTDate") ) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">SVR-12</td>
							                <td align="center"><i>
							                <%If Len(objRS("EOTDate"))> 0 then%>
							                <%=DateAdd("ww",12, objRS("EOTDate"))%>
							                <input type="hidden" name="txtPredictSVR12" value="<%=DateAdd("ww",12, objRS("EOTDate"))%>">
							                <%else%>
							                <%=DateAdd("ww",12, objRS("EOTPredictDate")) %>
							                <input type="hidden" name="txtPredictSVR12" value="<%=DateAdd("ww",12, objRS("EOTPredictDate"))%>">
							                <%end if %>
							                &nbsp; </i></td>
							                <td align="center"><Select name=txtSVR12VisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("SVR12VisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("SVR12VisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("SVR12VisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("SVR12VisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("SVR12VisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("SVR12VisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("SVR12VisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("SVR12VisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("SVR12VisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("SVR12VisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("SVR12VisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("SVR12VisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("SVR12VisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtSVR12Labs" value="<%=objRS("SVR12Labs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtSVR12Date" onBlur="validate_date(this,'SVR12 Date')" value="<%=objRS("SVR12Date")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtSVR12VL" value="<%=objRS("SVR12VL")%>" maxlength=10 size=5 >IU/ml</td>
							               <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while objRS3("LabDate")< DateAdd("ww",24, objRS("EOTDate"))%>
							                 <%if objRS3("LabDate")>=  DateAdd("ww",12, objRS("EOTDate"))  then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>
							             <tr>
							                <td bgcolor="#dbdbdb">SVR-24</td>
							                <td align="center"><i><%If Len(objRS("EOTDate"))> 0 then response.write DateAdd("ww",24, objRS("EOTDate")) else response.write DateAdd("ww",24, objRS("EOTPredictDate")) %>&nbsp; </td>
							                <td align="center"><Select name=txtSVRVisitWith >
									                <Option >
									                <Option value="Kiran Bambha" <% If objRS("SVRVisitWith")="Kiran Bambha" Then Response.Write "Selected"%> >Bambha
									                <Option value="Renuka Bhattacharya" <% If objRS("SVRVisitWith")="Renuka Bhattacharya" Then Response.Write "Selected"%> >Bhattacharya
									                <Option value="Scott Biggins" <% If objRS("SVRVisitWith")="Scott Biggins" Then Response.Write "Selected"%> >Biggins
									               <Option value="Robert Carithers" <% If objRS("SVRVisitWith")="Robert Carithers" Then Response.Write "Selected"%> >Carithers
									                <Option value="Rex Cheng" <% If objRS("SVRVisitWith")="Rex Cheng" Then Response.Write "Selected"%> >Cheng
									                <Option value="Marie Hawley" <% If objRS("SVRVisitWith")="Marie Hawley" Then Response.Write "Selected"%> >Hawley
									                <Option value ="Ives Hot" <% If objRS("SVRVisitWith")="Ives Hot" Then Response.Write "Selected"%> >Hot
									                <Option value ="Sonia Hussain" <% If objRS("SVRVisitWith")="Sonia Hussain" Then Response.Write "Selected"%> >Hussain
									                <Option value="Charles Landis" <% If objRS("SVRVisitWith")="Charles Landis" Then Response.Write "Selected"%> >Landis
									                <Option value="Iris Liou" <% If objRS("SVRVisitWith")="Iris Liou" Then Response.Write "Selected"%> >Liou
									                <Option value="Min Kyung Lyou" <% If objRS("SVRVisitWith")="Min Kyung Lyou" Then Response.Write "Selected"%> >Lyou
									                <Option value = "Sean Rossiter" <% If objRS("SVRVisitWith")="Sean Rossiter" Then Response.Write "Selected"%> >Rossiter
									                <Option value="Lei Yu" <% If objRS("SVRVisitWith")="Lei Yu" Then Response.Write "Selected"%> >Yu
								                </Select></td>
								            <td align="center"><input type=text name="txtSVRLabs" value="<%=objRS("SVRLabs")%>" maxlength=500 size=30 ></td>
							                <td align="center"><input type=text name="txtSVRDate" onBlur="validate_date(this,'SVR Date')" value="<%=objRS("SVRDate")%>" maxlength=10 size=10 ></td>
							                <td align="center"><input type=text name="txtSVRVL" value="<%=objRS("SVRVL")%>" maxlength=10 size=5 >IU/ml</td>
							                <td ><i><font size=-2>
							                 <%If not objRS3.EOF then%>
							                 <%Do while  objRS3("LabDate")< DateAdd("ww",48, objRS("EOTDate"))%>
							                 <%if objRS3("LabDate")>=  DateAdd("ww",24, objRS("EOTDate")) then %>
							                     <%="<br>"&objRS3("LabValue")&" on "&objRS3("LabDate")%>
							                 <% End if
							                 objRS3.MoveNext
					                          If  objRS3.EOF then Exit Do
							                    Loop %>
							                 <%end if %>
							                 </i></font>&nbsp; </td>
							             </tr>

						               </Table>

						               <%objRS3.Close
                                        Set objRS3 = Nothing %>

					                    <br />End of referral date:<input type=text name="txtTerminatedDate" onBlur="validate_date(this,'Terminated Date')" value="<%=objRS("TerminatedDate")%>" maxlength=10 size=10 >
					                    Reason:<Select name="txtReasonTerminated" >
									                <Option <% If objRS("ReasonTerminated")="" Then Response.Write "Selected"%>>
									                <Option <% If objRS("ReasonTerminated")="SVR" Then Response.Write "Selected"%>>SVR
									                <Option <% If objRS("ReasonTerminated")="Virological Breakthrough" Then Response.Write "Selected"%>>Virological Breakthrough
									                <Option <% If objRS("ReasonTerminated")="Relapse" Then Response.Write "Selected"%>>Relapse
									                <Option <% If objRS("ReasonTerminated")="Partial Response" Then Response.Write "Selected"%>>Partial Response
									                <Option <% If objRS("ReasonTerminated")="Null Response" Then Response.Write "Selected"%>>Null Response
									                <Option <% If objRS("ReasonTerminated")="Discontinued; Adverse Event" Then Response.Write "Selected"%>>Discontinued; Adverse Event
								                    <Option <% If objRS("ReasonTerminated")="Discontinued; Other" Then Response.Write "Selected"%>>Discontinued; Other
								                </Select>
					                    <br />Reason Other: <input type=text name="txtReasonTerminatedComment" value="<%=objRS("ReasonTerminatedComment")%>" maxlength=500 size=80 >
					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr>
							<td><%if Session("user_id")="mpeccoud" or Session("user_id") = "mroston" or Session("user_id")="wulffp" or Session("user_id")="melche" or Session("user_id")="gibbok" or Session("user_id")="ngcrawfo" or Session("user_id")="kattie" or Session("user_id")="bigginss" or Session("user_id")="kbambha"  or Session("user_id")="iliou" or Session("user_id")="renuka" or Session("user_id")="leiyu" or Session("user_id")="rexc" or Session("user_id")="kkong88" or   Session("user_id")="mlyou720" or   Session("user_id")="rossiter"  or Session("user_id")="amymun" or Session("user_id")="isipols" or Session("user_id")="reidtn" or Session("user_id")="stenwall" or Session("user_id")="hoti" or Session("user_id")="rbarrack" or Session("user_id") = "kamika" or Session("user_id")="carlyb5" or Session("user_id")="kelsey8" or Session("user_id")="amyl2813" or Session("user_id")="khussain" or Session("user_id")="rnorth" or Session("user_id")="mkester" or Session("user_id")="sthager2"  then %>
								<input type="hidden" name="txtHCVID" value=<%=objRS("HCVID")%> >
								<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
								<%end if %>
								</form></td>
							<td><form target="report" action="LetterPatientSchedule.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
							    <input type="hidden" name="txtHCVID" value=<%=objRS("HCVID")%> >
								<input type=submit name=btnSubmit value="Patient Schedule Letter" >
								</form></td>
						</tr>
					</table>


				<%End If


					'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing



		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing

        conn_mind.Close
        Set conn_mind = Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

