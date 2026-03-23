<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<%
Dim conn_max,rse,rsd,htm,patientId,action,note,pp1,pp2,pp2c,pp3,pp4
patientId = Request("ID")
action = Request("action")
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rse = conn_max.Execute("SELECT EmployeeID FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
Set rsd = conn_max.Execute("SELECT MRN='U'+Replace(HospitalNum,'-',''),FirstName,LastName,Gender FROM PatientDemographic WHERE PatientID = " & patientId)
If rsd("Gender") = "F" Then
	pp1 = "her"
	pp2 = "she"
	pp2c = "She"
	pp3 = "her"
	pp4 = "Ms."
Else
	pp1 = "him"
	pp2 = "he"
	pp2c = "He"
	pp3 = "his"
	pp4 = "Mr."
End If
If action = "Preview Note" Then
	note = noteHtm("Preview Note")
	Response.Write "<form action=noteLASGtr50.asp?ID=" & patientId & " method=post>" & _
	"<input type=submit name=action value='Send to ORCA'><p/>" & _
	"<input type=hidden name=note value=""" & Replace(note,Chr(34),"''") & """>" & note
ElseIf action = "Send to ORCA" Then
	saveNote rsd("MRN"),Request("note"),"TRANO^flex","Transplant Services",Date,0,0,0,0,"",""
	conn_max.Execute("INSERT INTO LungCommunication (PatientID,ComDate,EmployeeID,Type,Message,CreationDate,Subject)" & _
	" VALUES (" & patientId & ",'" & Now() & "'," & rse("EmployeeID") & ",'Phone message','" & sqlStr(Request("note")) & "','" & Now() & "','Lung LAS>50 Status')")
	Response.Write "<p><font color=purple><b>NOTE SENT TO ORCA!</b></font></p>" & Request("note")
Else
	Response.Write "<form action=noteLASGtr50.asp?ID=" & patientId & " method=post>" & _
	"<input type=submit name=action value='Preview Note'><p/>" & noteHtm("Edit Note")
End If
Response.Write "</form>"

Function noteHtm(action)
	htm = "<html><body bgcolor=white style='font:10pt Arial'>" & _
	"<b>Lung LAS>50 Status for "&rsd("FirstName")&" "&rsd("LastName")&" "&rsd("MRN")&" as of "
	If action = "Edit Note" Then
		htm = htm + "<input type=text name=lasDt onBlur=""validate_date(this,'Date')"" maxlength=10 size=10>"
	Else
		htm = htm + Request("lasDt")
	End If
	htm = htm + ".</b><p/>Spoke with "&pp4&" "&rsd("LastName")&" by phone for LAS>50 status and "&pp2&" reports:"&_
	"<p/>1. Assisted Ventilation: "
	If action = "Edit Note" Then
		htm = htm + "<select name=vent><option>No Assisted Ventilation<option>CPAP<option>BIPAP<option>Intermittent Mechanical<option>Continuous Mechanical</select>"
	Else
		htm = htm + Request("vent")
	End If
	htm = htm + "<p/>2. Supplemental Oxygen: "
	If action = "Edit Note" Then
		htm = htm + "<br><input type=radio name=so2 value=1> "&pp4&" "&rsd("LastName")&" reports that "&pp2&" is using the same amount of supplemental oxygen as when "&pp2&" was last formally assessed on <input type=text name=so21dt onBlur=""validate_date(this,'Date')"" maxlength=10 size=10>."
		htm = htm + "<br><input type=radio name=so2 value=2> "&pp4&" "&rsd("LastName")&" reports that "&pp3&" oxygen use has changed.  This may require additional assessment to obtain accurate data for LAS status."
		htm = htm + "<br><input type=radio name=so2 value=3> Other: <input type=text name=so23oth size=129>"
	Else
		If Request("so2") = "1" Then
			htm = htm + pp4&" "&rsd("LastName")&" reports that "&pp2&" is using the same amount of supplemental oxygen as when "&pp2&" was last formally assessed on "&Request("so21dt")&"."
		ElseIf Request("so2") = "2" Then
			htm = htm + pp4&" "&rsd("LastName")&" reports that "&pp3&" oxygen use has changed.  This may require additional assessment to obtain accurate data for LAS status."
		ElseIf Request("so2") = "3" Then
			htm = htm + Replace(Request("so23oth"),vbcrlf,"<br>")
		End If
	End If
	If action = "Edit Note" Then
		htm = htm + "<p/>3. Current pCO2: <br><input type=radio name=pco2 value=1> "&pp4&" "&rsd("LastName")&" has not had an updated ABG or VBG during the previous 14 day interval."
	ElseIf Request("pco2") = "1" Then
		htm = htm + "<p/>3. Current pCO2: "&pp4&" "&rsd("LastName")&" has not had an updated ABG or VBG during the previous 14 day interval."
	End If
	If action = "Edit Note" Then
		htm = htm + "<p/><textarea style='font:10pt Arial' rows=7 cols=100 name=other></textarea>"
	Else
		htm = htm + "<p/>" + Replace(Request("other"),vbcrlf,"<br>")
	End If
	htm = htm + "</body></html>"
	noteHtm = htm
End Function
Function sqlStr(str)
	sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
rse.Close
Set rse = Nothing
rsd.Close
Set rsd = Nothing
conn_max.Close
Set conn_max = Nothing
%>