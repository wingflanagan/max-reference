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
					Dim fuResult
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


            Set objRS1 =  Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * from max_adm.listIDTreatedCovid where TmtID is null  " , oConn, 1, 3

			Do While not objRS1.EOF
                 'Start building the SQL string
					            strInsert = "Insert into IDTreatedCovid (PatientID"
					            strValues = "Values (" &CStr(objRS1("PatientID")) & " "

                               
					            strInsert = strInsert & ", Organ"
					            strValues = strValues &", '"& Cstr(objRS1("Organ"))&"' "
					            

					            strInsert = strInsert & ", POSDate"
					            strValues = strValues &", '"& Cstr(objRS1("FirstPosDate"))&"' "
					            
					            strInsert = strInsert & ", DueDate"
					            strValues = strValues &", '" & FormatDateTime(dateAdd("d",28,objRS1("FirstPosDate")),2)&"' "
					            
					            
					            strInsert = strInsert & ", Done"
					            strValues = strValues &", '0' "
					            
					            strInsert = strInsert & ", Research"
					            strValues = strValues &", '0' "



					            'Create the command object
					            Set objCmd = Server.CreateObject("ADODB.Command")

					            'Set the command object properties
					            Set objCmd.ActiveConnection = oConn
					            objCmd.CommandText = strInsert &") "& strValues &")"
					            objCmd.CommandType = adCmdText

					            'Execute the command
					            objCmd.Execute
            
                     objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing


			If Request.Form("Action") = "Save" Then

					'Set required variables
					adCmdText = 1
					
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.listIDTreatedCovid where Done=0 and TmtID is not null  " , oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update  table
						strSQL = "UPDATE IDTreatedCovid SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("TmtID"))))&"'"
						
						If Request.Form("txtResearch"&objRS1("TmtID"))=1 then
						strSQL = strSQL & ", Research = 1"
						else
						strSQL = strSQL & ", Research = 0"
						End If
						
						If Request.Form("txtDone"&objRS1("TmtID"))=1 then
						strSQL = strSQL & ", Done = 1"
						strSQL = strSQL & ", DoneBy = '"& Cstr(UserRS("UserName"))&" " &Date() &"'"
						else
						strSQL = strSQL & ", Done = 0"
						End If
												

						'Set the Where clause
						strSQL = strSQL & " Where (TmtID ='" & objRS1("TmtID")&"') "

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
					
					UserRS.Close
					Set UserRS = Nothing

				End If

If Session("user_id")= "mpeccoud" then

				'Check if new patients have CovidAb Positive

			     Set objRS = Server.CreateObject("ADODB.Recordset")
			    objRS.Open "Select HospitalNum,FirstPosDate,max_adm.qFirstPosCovid.PatientID,Organ from max_adm.qFirstPosCovid  INNER JOIN  PatientDemographic ON max_adm.qFirstPosCovid.PatientID = PatientDemographic.PatientID  " , oConn, 1, 3
				Do While not objRS.EOF
				         MRN = "U" & Replace(objRS("HospitalNum"),"-","")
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
            		        " AND b.collect_dttm >'"&objRS("FirstPosDate")&"' "& _
            		        " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		        " AND m.mcode in ('NCVIGR') "& _
            		        " AND r.test_mcode_seq = m.mcode_seq"& _
            		        " ORDER BY b.collect_dttm  desc"

                            Set MindRS = conn_mind.Execute(sql)
                            If not MindRS.EOF then
                                    fuDt =  MindRS("collect_dttm")
                                    fuResult =  MindRS("result_txt")
                            Else
				                    fuDt = ""
				            end if
                             MindRS.Close
                            Set MindRS = Nothing
     		        
				        If Len(fuDt)>0 then
				            Set objRS1 = Server.CreateObject("ADODB.Recordset")
            			    objRS1.Open "Select * from IDTreatedCovid where PatientID='"&objRS("PatientID")&"' and FUDate = '"&fuDt&"' " , oConn, 1, 3

            			    If objRS1.EOF then
                                'Start building the SQL string
					            strInsert = "Insert into IDTreatedCovid (PatientID"
					            strValues = "Values (" &CStr(objRS("PatientID")) & " "

                               
					            strInsert = strInsert & ", Organ"
					            strValues = strValues &", '"& Cstr(objRS("Organ"))&"' "
					            

					            strInsert = strInsert & ", POSDate"
					            strValues = strValues &", '"& Cstr(objRS("FirstPosDate"))&"' "
					            
					            strInsert = strInsert & ", DueDate"
					            strValues = strValues &", '" & FormatDateTime(dateAdd("d",28,objRS("FirstPosDate")),2)&"' "
					            
					             strInsert = strInsert & ", FUDate"
					            strValues = strValues &", '"&fuDt&"' "
					            
					             strInsert = strInsert & ", FUResult"
					            strValues = strValues &", '"&fuResult&"' "

					            strInsert = strInsert & ", Done"
					            strValues = strValues &", '0' "
					            
					            strInsert = strInsert & ", Research"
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
                End If
				objRS.MoveNext
				Loop

				objRS.Close
				Set objRS = Nothing

End if


					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of Transplant Patients and COVID-19 Antibody Test</b></font></td>
					</tr>
			</table>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
            
            if Request.QueryString("ORD")="PA" then
                objRS1.Open "Select * from max_adm.listIDTreatedCovid where Done=0  order by  LastName ASC, FirstPosDate,FUDate  " , oConn, 1, 3
            Elseif Request.QueryString("ORD")="OR" then
                objRS1.Open "Select * from max_adm.listIDTreatedCovid where Done=0 order by Organ, FirstPosDate,FUDate  " , oConn, 1, 3
            Elseif Request.QueryString("ORD")="DA" then
                objRS1.Open "Select * from max_adm.listIDTreatedCovid where Done=0 order by  FirstPosDate,FUDate  " , oConn, 1, 3
            Else
			    objRS1.Open "Select * from max_adm.listIDTreatedCovid where Done=0 order by  FirstPosDate,FUDate  " , oConn, 1, 3
			End If

				%>
			<form action="ListCovidAb.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">

				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/ListCovidAb.asp_ORD=PA><font size="-1">Patient Name</font></a></th>
				
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/ListCovidAb.asp_ORD=OR ><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Status</th>
				
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/ListCovidAb.asp_ORD=DA ><font size="-1">Covid PCR POS</font></a></th>
				
				<th bgcolor="#dbdbdb"><font size="-1">Due Date (+28 days)</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Next Appoint</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">COVID Ab</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Research</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Done</font></th>
			<%If not objRS1.EOF  then

				Do While not objRS1.EOF


					' get scheduled appt date
				  sql = "SELECT min(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND rev_status = 'A'" & _
				  " AND appt_start_dttm >= '"&Now()&"'" & _
				  " AND appt_status = 'SCH'"
				  Set MindRS = conn_mind.Execute(sql)
				  If Not MindRS.EOF Then
				    apptDt = MindRS(0)
				  Else
				    apptDt = ""
				  End If
				  MindRS.Close
				  Set MindRS = Nothing

			
				%>
				<tr bgcolor=<%=bgColor %> >
				    <td align="center" width="14%">
				    <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<a  href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%elseif objRS1("Organ")="Heart" then %>
					<a href=<%=Session("max2Url")%>Heart/default.aspx?tab=demog&page=vbs/Heart/patient/demographic.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%else %>
					<a  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%end if %>
				
				    <td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%if objRS1("Organ") = "Lung"  then response.write objRS1("LungPatientStatus") else if objRS1("Organ") = "Heart"  then response.write objRS1("HeartPatientStatus") else response.write objRS1("PatientStatus")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("FirstPosDate")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%If Len(objRS1("DueDate"))>0 then response.write objRS1("DueDate") else response.write FormatDateTime(dateAdd("d",28,objRS1("FirstPosDate")),2)%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=apptDt%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("FUDate")&"<br> "&objRS1("FUResult")%></font>&nbsp;</td>
					<%if Len(objRS1("TmtID"))>0 then %>
					<td align="center"><textarea rows=2 cols=20 name=txtComments<%=objRS1("TmtID")%>><%=objRS1("Comments")%></textarea></td>
					<td align="center" width="14%"><input type=checkbox name="txtResearch<%=objRS1("TmtID")%>" value=1 <% If objRS1("Research") Then Response.Write "CHECKED"%>></td>
				    <td align="center" ><input type=checkbox name="txtDone<%=objRS1("TmtID")%>" value=1 <% If objRS1("Done") Then Response.Write "CHECKED"%>></td>
				    <%else %>
				    <td align="center">&nbsp;</td>
					<td align="center" width="14%">&nbsp;</td>
					<td align="center">&nbsp;</td>
				    <%end if%>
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

                    <form target="report" action="listAllCovidAb.asp" method=post name=frmDisplay ID="Form1">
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
