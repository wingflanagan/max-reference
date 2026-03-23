<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
<html>
<head><title>Lung Tiedi Questionnaire</title></head>
<body bgcolor=white style="font:10pt Arial">
<%
Dim conn_max,rs,Job,MRN,age,o2L,o2eL,mySql
Function sqlStr(str)
	sqlStr = Replace(Replace(str,"'","''"),CHR(34),"&quot;")
End Function

Function IfBlank(str,nStr)
	If Len(str) = 0 Then
		IfBlank = nStr
	Else
		IfBlank = str
	End If
End Function

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT Job FROM LungEmployees WHERE EmployeeLogin = '" & Session("user_id") & "'")
If Not rs.EOF Then Job = rs(0)
rs.Close
Set rs = Nothing
If Len(Request("btnSubmit")) > 0 Then
	conn_max.Execute("DELETE FROM LungTiediQuestionnaire WHERE PatientID = " & Request("ID") & " AND ReferralID = " & Request("Referral") & " AND DoneDt = '" & Request("DoneDt") & "'")
	mySql = "INSERT INTO LungTiediQuestionnaire (PatientID,ReferralID,DoneDt,DoneBy,UpdDt,fnStatus,Working" & _
	",are,aret,Hosp,HospI,HospR,o2,o2L,o2e,o2eL,Diabetes,Insulin,Dialysis,KidneyTx,Cancer,CancerDt,CancerType,CancerST,CancerRT,CancerDR,CancerLD)" & _
	" VALUES (" & Request("ID") & "," & Request("Referral") & ",'" & Request("DoneDt") & "','" & Session("user_id") & "',getdate(),'" & Request("fnStatus") & "',"
	If Request("work") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("work") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("are") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("are") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("aret") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("aret") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("hosp") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("hosp") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("hospi") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("hospi") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("hospr") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("hospr") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("o2") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("o2") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Len(Request("o2L")) > 0 Then
		mySql = mySql & Request("o2L") & ","
	Else
		mySql = mySql & "null,"
	End If
	If Request("o2e") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("o2e") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Len(Request("o2eL")) > 0 Then
		mySql = mySql & Request("o2eL") & ","
	Else
		mySql = mySql & "null,"
	End If
	If Request("diabetes") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("diabetes") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("insulin") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("insulin") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("dialysis") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("dialysis") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("kidneytx") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("kidneytx") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Request("cancer") = "1" Then
		mySql = mySql & "1,"
	ElseIf Request("cancer") = "0" Then
		mySql = mySql & "0,"
	Else
		mySql = mySql & "null,"
	End If
	If Len(Request("cancerDt")) > 0 Then
		mySql = mySql & "'" & Request("cancerDt") & "',"
	Else
		mySql = mySql & "null,"
	End If
	If Len(Request("cancerType")) > 0 Then
		mySql = mySql & "'" & sqlStr(Request("cancerType")) & "',"
	Else
		mySql = mySql & "null,"
	End If
	If Request("cancerST") = "1" Then
		mySql = mySql & "1,"
	Else
		mySql = mySql & "0,"
	End If
	If Request("cancerRT") = "1" Then
		mySql = mySql & "1,"
	Else
		mySql = mySql & "0,"
	End If
	If Request("cancerDR") = "1" Then
		mySql = mySql & "1,"
	Else
		mySql = mySql & "0,"
	End If
	If Request("cancerLD") = "1" Then
		mySql = mySql & "1)"
	Else
		mySql = mySql & "0)"
	End If
	conn_max.Execute(mySql)
End If
Set rs = conn_max.Execute("SELECT d.*,t.TxDate" & _
" FROM PatientDemographic d,LungTransplants t" & _
" WHERE d.PatientID = " & Request("ID") & _
" AND d.PatientID = t.PatientID" & _
" AND t.ReferralID = " & Request("Referral"))
MRN = "U"&Replace(rs("HospitalNum"),"-","")
age = Int((Date-rs("DOB"))/365.25)
%>
<form action="TiediQuestionnaire.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>&DoneDt=<%=Request("DoneDt")%>" method=post>
<table width=635 border=0 cellpadding=0 cellspacing=0 style="font:11pt Arial;color:purple">
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;<%=MRN%></td>
<td><b><%=rs("PatientType")%>&nbsp;<%=rs("TxDate")%></td>
<td><b>DOB <%=rs("DOB")%></td>
<td align=right>
<%If Job = "Nurse" And Request("btnSubmit") <> "Print Preview" Then%>
	<input type=submit name=btnSubmit value="Print Preview">
<%Else%>
	<input type=button value=Print onclick="window.print()">
<%End If%>
</td></tr><tr><td colspan=4><hr noshade></td></tr>
</table>
<%
rs.Close
Set rs = Nothing
Set rs = Server.CreateObject("ADODB.Recordset")
rs.Open "SELECT * FROM LungTiediQuestionnaire" & _
" WHERE PatientID = " & Request("ID") & _
" AND ReferralID = " & Request("Referral") & _
" AND DoneDt = '" & Request("DoneDt") & "'",conn_max,1,3
%>
<p><b><%=rs("DoneDt")%> TRF - Since Last Clinic Visit </b>
<%If Len(rs("DoneBy")) > 0 Then%>
	(updated <%=rs("UpdDt")%> by <%=rs("DoneBy")%>)
<%End If%>
</p><table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr bgcolor=lightyellow align=center><td><b>Years 1-5</td></tr>
<tr><td><b>Functional Status:</b>
<Select name=fnStatus><option>
<option <%If rs("fnStatus")="100%-Normal, no complaints, no evidence of disease" Then Response.Write "selected"%>>100%-Normal, no complaints, no evidence of disease
<option <%If rs("fnStatus")="90%-Able to carry on normal activity: minor symptoms of disease" Then Response.Write "selected"%>>90%-Able to carry on normal activity: minor symptoms of disease
<option <%If rs("fnStatus")="80%-Normal activity with effort: some symptoms of disease" Then Response.Write "selected"%>>80%-Normal activity with effort: some symptoms of disease
<option <%If rs("fnStatus")="70%-Cares for self: unable to carry on normal activity or active work" Then Response.Write "selected"%>>70%-Cares for self: unable to carry on normal activity or active work
<option <%If rs("fnStatus")="60%-Requires occasional assistance but is able to care for needs" Then Response.Write "selected"%>>60%-Requires occasional assistance but is able to care for needs
<option <%If rs("fnStatus")="50%-Requires considerable assistance and frequent medical care" Then Response.Write "selected"%>>50%-Requires considerable assistance and frequent medical care
<option <%If rs("fnStatus")="40%-Disabled: requires special care and assistance" Then Response.Write "selected"%>>40%-Disabled: requires special care and assistance
<option <%If rs("fnStatus")="30%-Severely disabled: hospitalization is indicated, death not imminent" Then Response.Write "selected"%>>30%-Severely disabled: hospitalization is indicated, death not imminent
<option <%If rs("fnStatus")="20%-Very sick, hospitalization necessary: active treatment necessary" Then Response.Write "selected"%>>20%-Very sick, hospitalization necessary: active treatment necessary
<option <%If rs("fnStatus")="10%-Moribund, fatal processes progressing rapidly" Then Response.Write "selected"%>>10%-Moribund, fatal processes progressing rapidly
<option <%If rs("fnStatus")="Unknown" Then Response.Write "selected"%>>Unknown
</select></td></tr>
<tr><td><b>Working for income?</b> <input type=radio name=work value=1 <%If rs("Working") Then Response.Write "checked"%>>Yes <input type=radio name=work value=0 <%If Not rs("Working") Then Response.Write "checked"%>>No</td></tr>
<tr><td><b>Acute rejection episode?</b> <input type=radio name=are value=1 <%If rs("are") Then Response.Write "checked"%>>Yes <input type=radio name=are value=0 <%If Not rs("are") Then Response.Write "checked"%>>No
&nbsp;&nbsp;&nbsp;If yes, treatment? <input type=radio name=aret value=1 <%If rs("aret") Then Response.Write "checked"%>>Yes <input type=radio name=aret value=0 <%If Not rs("aret") Then Response.Write "checked"%>>No</td></tr>
<tr><td><b>Hospitalized?</b> <input type=radio name=hosp value=1 <%If rs("Hosp") Then Response.Write "checked"%>>Yes <input type=radio name=hosp value=0 <%If Not rs("Hosp") Then Response.Write "checked"%>>No
&nbsp;&nbsp;&nbsp;Due to infection? <input type=radio name=hospi value=1 <%If rs("HospI") Then Response.Write "checked"%>>Yes <input type=radio name=hospi value=0 <%If Not rs("HospI") Then Response.Write "checked"%>>No
&nbsp;&nbsp;&nbsp;Due to rejection? <input type=radio name=hospr value=1 <%If rs("HospR") Then Response.Write "checked"%>>Yes <input type=radio name=hospr value=0 <%If Not rs("HospR") Then Response.Write "checked"%>>No</td></tr>
<tr bgcolor=lightyellow align=center><td><b>All Years</td></tr>
<tr><td><b>O2 at rest?</b> <input type=radio name=o2 value=1 <%If rs("o2") Then Response.Write "checked"%>>Yes <input type=radio name=o2 value=0 <%If Not rs("o2") Then Response.Write "checked"%>>No
&nbsp;&nbsp;&nbsp;If yes, how many L at rest?</b>
<Select name=o2L><option>
<%For o2L = 0 to 10%>
	<option <%If rs("o2L") = o2L Then Response.Write "selected"%>><%=o2L%>
<%Next%>
</select></td></tr>
<tr><td><b>O2 with exertion?</b> <input type=radio name=o2e value=1 <%If rs("o2e") Then Response.Write "checked"%>>Yes <input type=radio name=o2e value=0 <%If Not rs("o2e") Then Response.Write "checked"%>>No
&nbsp;&nbsp;&nbsp;If yes, how many L with exertion?</b>
<Select name=o2eL><option>
<%For o2eL = 0 to 10%>
	<option <%If rs("o2eL") = o2eL Then Response.Write "selected"%>><%=o2eL%>
<%Next%>
</select></td></tr>
<tr><td><b>New diabetes?</b> <input type=radio name=diabetes value=1 <%If rs("Diabetes") Then Response.Write "checked"%>>Yes <input type=radio name=diabetes value=0 <%If Not rs("Diabetes") Then Response.Write "checked"%>>No
&nbsp;&nbsp;&nbsp;If yes, insulin dependent? <input type=radio name=insulin value=1 <%If rs("Insulin") Then Response.Write "checked"%>>Yes <input type=radio name=insulin value=0 <%If Not rs("Insulin") Then Response.Write "checked"%>>No</td></tr>
<tr><td><b>Chronic dialysis?</b> <input type=radio name=dialysis value=1 <%If rs("Dialysis") Then Response.Write "checked"%>>Yes <input type=radio name=dialysis value=0 <%If Not rs("Dialysis") Then Response.Write "checked"%>>No</td></tr>
<tr><td><b>Renal transplant?</b> <input type=radio name=kidneytx value=1 <%If rs("KidneyTx") Then Response.Write "checked"%>>Yes <input type=radio name=kidneytx value=0 <%If Not rs("KidneyTx") Then Response.Write "checked"%>>No</td></tr>
<tr><td><b>Malignancy?</b> <input type=radio name=cancer value=1 <%If rs("Cancer") Then Response.Write "checked"%>>Yes <input type=radio name=cancer value=0 <%If Not rs("Cancer") Then Response.Write "checked"%>>No
&nbsp;&nbsp;&nbsp;If yes, Date: <input type=text name=cancerDt onBlur="validate_date(this,'Malignancy Date')" value="<%=rs("CancerDt")%>" maxlength=10 size=7 style="font:10pt Arial">
&nbsp;&nbsp;Type: <input type=text name=cancerType value="<%=rs("CancerType")%>" maxlength=80 size=30 style="font:10pt Arial">
<br>&nbsp;&nbsp;&nbsp;If yes, Type: <input type=checkbox name=cancerST value=1 <%If rs("CancerST") Then Response.Write "checked"%>>De novo solid tumor
<input type=checkbox name=cancerRT value=1 <%If rs("CancerRT") Then Response.Write "checked"%>>Recurrence of pre-tx
<input type=checkbox name=cancerDR value=1 <%If rs("CancerDR") Then Response.Write "checked"%>>Donor-derived
<input type=checkbox name=cancerLD value=1 <%If rs("CancerLD") Then Response.Write "checked"%>>PTLD or lymphoma
</td></tr>
</table><p/>
<%If Job = "Nurse" And Request("btnSubmit") <> "Print Preview" Then%>
	<input type=submit name=btnSubmit value="Save">
	<%If rs("Hosp") Or rs("Cancer") Then Response.Write "&nbsp;&nbsp;<a target=_blank href="&Session("max2Url")&"lung/default.aspx?tab=recreq&page=lung/patRecReqs.aspx&MRN="&MRN&"&ID="&Request("ID")&">Records Request</a>"
End If
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</form>
</body>
</html>