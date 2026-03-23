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

			<tr>

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS1bis
					Dim fuDt
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim tatyana
					Dim conn_tatyana
					Dim MindRS
					Dim bgColor
					bgColor = "#E0FFFF"
					Dim adVarChar
                    Dim adDate
					Dim istep
					Dim jstep
					Dim DateOfTx
					Dim maxlabdate
					Dim maxlabsdate
					Dim MindRS1
					Dim MyMail
					DIm objRSTest
					Dim UserRS
					Dim MRN
					Dim result
					Dim objRS5
					Dim sql
					Dim apptDt
					Dim maxcollectdate
					Dim previousMeds
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Server.ScriptTimeout = 180

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")




					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



					%>


				<td valign="top" width="597">




			<%adCmdText = 1



			If Request.Form("Action") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.listIDTreatedStrongy where Done='0' ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update  table
						strSQL = "UPDATE IDTreatedStrongy SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						strSQL = strSQL & ", Treatment = '"& Cstr(newstr(Request.Form("txtTreatment"&objRS1("TmtID"))))&"'"
						strSQL = strSQL & ", MedConfirmation = '"& Cstr(newstr(Request.Form("txtMedConfirmation"&objRS1("TmtID"))))&"'"
						If Len(Request.Form("txtTreatmtDate"&objRS1("TmtID")))=0 then
						strSQL = strSQL & ", TreatmtDate = Null "
						else
						strSQL = strSQL & ", TreatmtDate = '"& Cstr(Request.Form("txtTreatmtDate"&objRS1("TmtID")))&"'"
						end if
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("TmtID"))))&"'"
						If Request.Form("txtDone"&objRS1("TmtID"))=1 then
						strSQL = strSQL & ", Done = 1"
						else
						strSQL = strSQL & ", Done = 0"
						End If
						If Len(Request.Form("txtFUResult"&objRS1("TmtID")))>0 then
						strSQL = strSQL & ", FUResult = '"& Cstr(newstr(Request.Form("txtFUResult"&objRS1("TmtID"))))&"'"
						End if

						'Set the Where clause
						strSQL = strSQL & " Where (TmtID =" & objRS1("TmtID")&") "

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

			'Check if new patients have Strongy Positive in tables IDReviewPre and IDReview

			     Set objRS = Server.CreateObject("ADODB.Recordset")
			    objRS.Open "Select * from IDReviewPre where Site like '%Strongyloides%' and Result like '%Positive%'  " , oConn, 1, 3
				Do While not objRS.EOF
				        Set objRS1 = Server.CreateObject("ADODB.Recordset")
            			objRS1.Open "Select * from IDTreatedStrongy where PatientID='"&objRS("PatientID")&"' and POSDate = '"&objRS("CultureDate")&"' " , oConn, 1, 3

            			If objRS1.EOF then

            			     'Start building the SQL string
					            strInsert = "Insert into IDTreatedStrongy (PatientID"
					            strValues = "Values (" &CStr(objRS("PatientID")) & " "

                                Set objRS2 = Server.CreateObject("ADODB.Recordset")
            			        objRS2.Open "Select MaxOrgan from max_adm.qAllOrganPatientsStrongy where PatientID='"&objRS("PatientID")&"'  " , oConn, 1, 3
            			        If not objRS2.EOF then
					            strInsert = strInsert & ", Organ"
					            strValues = strValues &", '"& Cstr(objRS2("MaxOrgan"))&"' "
					            End If
					            objRS2.Close
				                Set objRS2 = Nothing

					            strInsert = strInsert & ", POSDate"
					            strValues = strValues &", '"& Cstr(objRS("CultureDate"))&"' "


					             strInsert = strInsert & ", DueDate"
					            strValues = strValues &", '" & FormatDateTime(dateAdd("m",6,objRS("CultureDate")),2)&"' "

					            strInsert = strInsert & ", Done"
					            strValues = strValues &", '0' "



					            'Create the command object
					            Set objCmd = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd.ActiveConnection = oConn
					            objCmd.CommandText = strInsert &") "& strValues &")"
					            objCmd.CommandType = adCmdText

					            'Execute the command
					            objCmd.Execute

            			End If

            			objRS1.Close
				        Set objRS1 = Nothing

				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing


				'Check if new patients have Strongy Positive in tables IDReviewPre and IDReview

			     Set objRS = Server.CreateObject("ADODB.Recordset")
			    objRS.Open "Select * from IDReview where Site like '%Strongyloides%' and Result like '%Positive%'  " , oConn, 1, 3
				Do While not objRS.EOF
				        Set objRS1 = Server.CreateObject("ADODB.Recordset")
            			objRS1.Open "Select * from IDTreatedStrongy where PatientID='"&objRS("PatientID")&"' and POSDate = '"&objRS("CultureDate")&"' " , oConn, 1, 3

            			If objRS1.EOF then

            			     'Start building the SQL string
					            strInsert = "Insert into IDTreatedStrongy (PatientID"
					            strValues = "Values (" &CStr(objRS("PatientID")) & " "

                                Set objRS2 = Server.CreateObject("ADODB.Recordset")
            			        objRS2.Open "Select MaxOrgan from max_adm.qAllOrganPatientsStrongy where PatientID='"&objRS("PatientID")&"'  " , oConn, 1, 3
            			        If not objRS2.EOF then
					            strInsert = strInsert & ", Organ"
					            strValues = strValues &", '"& Cstr(objRS2("MaxOrgan"))&"' "
					            End If
					            objRS2.Close
				                Set objRS2 = Nothing

					            strInsert = strInsert & ", POSDate"
					            strValues = strValues &", '"& Cstr(objRS("CultureDate"))&"' "


					             strInsert = strInsert & ", DueDate"
					            strValues = strValues &", '" & FormatDateTime(dateAdd("m",6,objRS("CultureDate")),2)&"' "

					            strInsert = strInsert & ", Done"
					            strValues = strValues &", '0' "



					            'Create the command object
					            Set objCmd = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd.ActiveConnection = oConn
					            objCmd.CommandText = strInsert &") "& strValues &")"
					            objCmd.CommandType = adCmdText

					            'Execute the command
					            objCmd.Execute

            			End If

            			objRS1.Close
				        Set objRS1 = Nothing

				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing



			'Display all patients to review



					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of Transplant Patients and Strongyloides Infection</b></font></td>
					</tr>
			</table>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

			objRS1.Open "Select * from max_adm.listIDTreatedStrongy where Done='0' order by  POSDate  " , oConn, 1, 3

				%>
			<form action="ListStrongyloides.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">

				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Organ</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Status</th>
				<th bgcolor="#dbdbdb"><font size="-1">Strongyloides POS</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Treatment</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Date of Treatment</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Medication Confirmation</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Next Appoint</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Due Date (+6mos)</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Strongyloides followup</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Done</font></th>
			<%If not objRS1.EOF  then

				Do While not objRS1.EOF


					' get scheduled appt date
				  sql = "SELECT min(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND rev_status = 'A'" & _
				  " AND appt_status = 'SCH'"
				  Set MindRS = conn_mind.Execute(sql)
				  If Not MindRS.EOF Then
				    apptDt = MindRS(0)
				  Else
				    apptDt = ""
				  End If
				  MindRS.Close
				  Set MindRS = Nothing

			If Len(objRS1("FUResult"))=0 or IsNUll(objRS1("FUResult")) then
				   MRN = "U" & Replace(objRS1("HospitalNum"),"-","")
				   sql = "SELECT distinct code=trim(m.mcode),test_units, b.collect_dttm,b.specimen_type, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND t.lab_result_txt not like '%Duplicate%'" & _
            		" AND t.lab_result_txt not like '%Cancelled%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Please see patient%'" & _
            		" AND b.collect_dttm >'"&objRS1("POSDate")&"' "& _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('RSTR2G','RSTR3G') "& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm  desc"

                    Set MindRS = conn_mind.Execute(sql)
                    If not MindRS.EOF then
                            fuDt =  MindRS("result_txt")&" "&MindRS("collect_dttm")
                    Else
				            fuDt = ""
				    end if
                     MindRS.Close
                    Set MindRS = Nothing
            End If
				%>
				<tr bgcolor=<%=bgColor %> ><td align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=infp&page=vbs/ID/InfectiousDisease.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("PatientStatus")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("POSDate")%></font>&nbsp;</td>
					<td align="center"><textarea rows=2 cols=20 name=txtTreatment<%=objRS1("TmtID")%>><%=objRS1("Treatment")%></textarea></td>
					<td align="center" width="10%"><input type=text name="txtTreatmtDate<%=objRS1("TmtID")%>" onBlur="validate_date(this,'Treatment Date')" maxlength=10 size=6 value="<%=objRS1("TreatmtDate")%>" ></td>
					<td align="center"><textarea rows=2 cols=20 name=txtMedConfirmation<%=objRS1("TmtID")%>><%=objRS1("MedConfirmation")%></textarea></td>
					<td align="center"><font size="-2"><%=apptDt%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("DueDate")%></font>&nbsp;</td>
					<% If Len(objRS1("FUResult"))>0 then%>
					<td align="center"><font size="-2"><%=objRS1("FUResult")%></font>&nbsp;</td>
					<%ElseIf Len(fuDt)>0 then%>
					<td align="center"><font size="-2"><%=fuDt%></font>&nbsp;
					<input type="hidden" name="txtFUResult<%=objRS1("TmtID")%>" value="<%=fuDt%>"> </td>
					<%Else%>
					<td align="center"><font size="-2"></font>&nbsp;</td>
					<%End If%>
					<td align="center"><textarea rows=2 cols=40 name=txtComments<%=objRS1("TmtID")%>><%=objRS1("Comments")%></textarea></td>
					<td align="center" width="14%"><input type=checkbox name="txtDone<%=objRS1("TmtID")%>" value=1 <% If objRS1("Done") Then Response.Write "CHECKED"%>></td>
				</tr>
				
				<%
				if bgColor = "#E0FFFF" then 
				bgColor = "white"
                else 
                bgColor = "#E0FFFF"
                End if
                
				objRS1.MoveNext
				Loop
				
				%>


			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>

					<%'Verify user access rights


					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE (Job='Nurse' or Job='ID Reviewer' or Job='PCC') and EmployeeLogin = '" &Session("user_id")& "'")


					If not UserRS.EOF then%>
					<br /><input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">
					<%End If
					UserRS.Close
					Set UserRS=Nothing%>

					</form>

                    <form target="report" action="listAllStrongy.asp" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Report of All Patients" ></form>

					<%


					oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing

					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
