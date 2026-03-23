<%Option Explicit%>
<html>
<head><title>MAX OTPSI</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim app,conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%> <%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<td><b><%=rs("PatientType")%></td>
<td><b>DOB <%=rs("DOB")%></td>
<td align=right><input type=button value=Print onclick='window.print();'></input></td></tr>
<tr><td colspan=4><hr noshade size=1></td></tr>
</table>
<b>Organ Transplant Psychiatric Screening on <%=Request("OTPSIDate")%></b><p/>
<%rs.Close
If Request("btnSubmit") = "Save" Then
    conn_max.Execute("DELETE FROM OTPSI WHERE PatientID = "&Request("ID")&" AND OTPSIDate = '"&Request("OTPSIDate")&"'")
    conn_max.Execute("INSERT INTO OTPSI (PatientID,OTPSIDate,PHQ2_1,PHQ2_2,GAD2_1,GAD2_2,AUDC_1,AUDC_2,AUDC_3,DX_1,DX_2,DX_3,DX_4,DX_5,HOSP,SUIC,REFP)"&_
    " VALUES ("&Request("ID")&",'"&Request("OTPSIDate")&"',"&_
    IfBlankNull(Request("PHQ2_1"))&","&IfBlankNull(Request("PHQ2_2"))&","&IfBlankNull(Request("GAD2_1"))&","&IfBlankNull(Request("GAD2_2"))&","&_
    IfBlankNull(Request("AUDC_1"))&","&IfBlankNull(Request("AUDC_2"))&","&IfBlankNull(Request("AUDC_3"))&","&_
    IfBlankNull(Request("DX_1"))&","&IfBlankNull(Request("DX_2"))&","&IfBlankNull(Request("DX_3"))&","&IfBlankNull(Request("DX_4"))&","&IfBlankNull(Request("DX_5"))&","&_
    IfBlankNull(Request("HOSP"))&","&IfBlankNull(Request("SUIC"))&","&IfBlankNull(Request("REFP"))&")")
ElseIf Request("btnSubmit") = "Delete" Then
    conn_max.Execute("DELETE FROM OTPSI WHERE PatientID = "&Request("ID")&" AND OTPSIDate = '"&Request("OTPSIDate")&"'")
    Response.Redirect "otpsiList.asp?ID="&Request("ID")
    Response.End
End If
Set rs = conn_max.Execute("SELECT * FROM OTPSI WHERE PatientID = "&Request("ID")&" AND OTPSIDate = '"&Request("OTPSIDate")&"'")
%>
<form action="otpsi.asp?ID=<%=Request("ID")%>&OTPSIDate=<%=Request("OTPSIDate")%>" method=post>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td colspan=5><b>PHQ-2</td></tr>
<tr><td><b>Over the past 2 weeks, how often have you been bothered by any of the following problems?</td><td><b>Not at all</td><td><b>Several Days</td><td><b>More than Half the Days</td><td><b>Nearly Every Day</td></tr>
<tr><td>1. Little interest or pleasure in doing things</td>
<td align=center><input type=radio name=PHQ2_1 value=0 <%If rs("PHQ2_1") = 0 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=PHQ2_1 value=1 <%If rs("PHQ2_1") = 1 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=PHQ2_1 value=2 <%If rs("PHQ2_1") = 2 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=PHQ2_1 value=3 <%If rs("PHQ2_1") = 3 Then Response.Write "checked=checked"%>></td></tr>
<tr><td>2. Feeling down, depressed or hopeless</td>
<td align=center><input type=radio name=PHQ2_2 value=0 <%If rs("PHQ2_2") = 0 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=PHQ2_2 value=1 <%If rs("PHQ2_2") = 1 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=PHQ2_2 value=2 <%If rs("PHQ2_2") = 2 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=PHQ2_2 value=3 <%If rs("PHQ2_2") = 3 Then Response.Write "checked=checked"%>></td></tr>
<tr><td colspan=5><b>Score: <%=rs("PHQ2_1")+rs("PHQ2_2")%></td></tr>
</table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td colspan=5><b>GAD-2</td></tr>
<tr><td><b>Over the past 2 weeks, how often have you been bothered by any of the following problems?</td><td><b>Not at all</td><td><b>Several Days</td><td><b>More than Half the Days</td><td><b>Nearly Every Day</td></tr>
<tr><td>3. Feeling nervous, anxious, or on edge</td>
<td align=center><input type=radio name=GAD2_1 value=0 <%If rs("GAD2_1") = 0 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=GAD2_1 value=1 <%If rs("GAD2_1") = 1 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=GAD2_1 value=2 <%If rs("GAD2_1") = 2 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=GAD2_1 value=3 <%If rs("GAD2_1") = 3 Then Response.Write "checked=checked"%>></td></tr>
<tr><td>4. Being unable to stop or control worrying</td>
<td align=center><input type=radio name=GAD2_2 value=0 <%If rs("GAD2_2") = 0 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=GAD2_2 value=1 <%If rs("GAD2_2") = 1 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=GAD2_2 value=2 <%If rs("GAD2_2") = 2 Then Response.Write "checked=checked"%>></td>
<td align=center><input type=radio name=GAD2_2 value=3 <%If rs("GAD2_2") = 3 Then Response.Write "checked=checked"%>></td></tr>
<tr><td colspan=5><b>Score: <%=rs("GAD2_1")+rs("GAD2_2")%></td></tr>
</table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td colspan=6><b>AUDIT-C</td></tr>
<tr><td>5. How often do you have a drink containing alcohol?</td>
<td align=center>Never<br><input type=radio name=AUDC_1 value=0 <%If rs("AUDC_1") = 0 Then Response.Write "checked=checked"%>></td>
<td align=center>Monthly or less<br><input type=radio name=AUDC_1 value=1 <%If rs("AUDC_1") = 1 Then Response.Write "checked=checked"%>></td>
<td align=center>2-4 times a month<br><input type=radio name=AUDC_1 value=2 <%If rs("AUDC_1") = 2 Then Response.Write "checked=checked"%>></td>
<td align=center>2-3 times a week<br><input type=radio name=AUDC_1 value=3 <%If rs("AUDC_1") = 3 Then Response.Write "checked=checked"%>></td>
<td align=center>4 or more times a week<br><input type=radio name=AUDC_1 value=4 <%If rs("AUDC_1") = 4 Then Response.Write "checked=checked"%>></td></tr>
<tr><td>6. How many standard drinks containing alcohol do you have on a typical day?</td>
<td align=center>1 or 2<br><input type=radio name=AUDC_2 value=0 <%If rs("AUDC_2") = 0 Then Response.Write "checked=checked"%>></td>
<td align=center>3 or 4<br><input type=radio name=AUDC_2 value=1 <%If rs("AUDC_2") = 1 Then Response.Write "checked=checked"%>></td>
<td align=center>5 or 6<br><input type=radio name=AUDC_2 value=2 <%If rs("AUDC_2") = 2 Then Response.Write "checked=checked"%>></td>
<td align=center>7 to 9<br><input type=radio name=AUDC_2 value=3 <%If rs("AUDC_2") = 3 Then Response.Write "checked=checked"%>></td>
<td align=center>10 or more<br><input type=radio name=AUDC_2 value=4 <%If rs("AUDC_2") = 4 Then Response.Write "checked=checked"%>></td></tr>
<tr><td>7. How often do you have 6 or more drinks on one occasion?</td>
<td align=center>Never<br><input type=radio name=AUDC_3 value=0 <%If rs("AUDC_3") = 0 Then Response.Write "checked=checked"%>></td>
<td align=center>Less than monthly<br><input type=radio name=AUDC_3 value=1 <%If rs("AUDC_3") = 1 Then Response.Write "checked=checked"%>></td>
<td align=center>Monthly<br><input type=radio name=AUDC_3 value=2 <%If rs("AUDC_3") = 2 Then Response.Write "checked=checked"%>></td>
<td align=center>Weekly<br><input type=radio name=AUDC_3 value=3 <%If rs("AUDC_3") = 3 Then Response.Write "checked=checked"%>></td>
<td align=center>Daily or almost daily<br><input type=radio name=AUDC_3 value=4 <%If rs("AUDC_3") = 4 Then Response.Write "checked=checked"%>></td></tr>
<tr><td colspan=6><b>Score: <%=rs("AUDC_1")+rs("AUDC_2")+rs("AUDC_3")%></td></tr>
</table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td>8. Have you ever been diagnosed by a doctor, therapist or counselor with any of the following mental health conditions?</td>
<td align=center>Bipolar disorder<br><input type=checkbox name=DX_1 value=1 <%If rs("DX_1") = True Then Response.Write "checked"%>></td>
<td align=center>Schizophrenia<br><input type=checkbox name=DX_2 value=1 <%If rs("DX_2") = True Then Response.Write "checked"%>></td>
<td align=center>Schizoaffective disorder<br><input type=checkbox name=DX_3 value=1 <%If rs("DX_3") = True Then Response.Write "checked"%>></td>
<td align=center>Borderline personality disorder<br><input type=checkbox name=DX_4 value=1 <%If rs("DX_4") = True Then Response.Write "checked"%>></td>
<td align=center>Antisocial personality disorder<br><input type=checkbox name=DX_5 value=1 <%If rs("DX_5") = True Then Response.Write "checked"%>></td></tr>
</table>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td>9. Have you ever had to stay in a hospital overnight for 1 or more days because of a mental health condition (e.g., depression, bipolar disorder)?</td>
<td nowrap>Yes<input type=radio name=HOSP value=1 <%If rs("HOSP") = True Then Response.Write "checked=checked"%>></td>
<td nowrap>No<input type=radio name=HOSP value=0 <%If rs("HOSP") = False Then Response.Write "checked=checked"%>></td></tr>
<tr><td>10. Have you ever tried to take your own life/attempted suicide?</td>
<td nowrap>Yes<input type=radio name=SUIC value=1 <%If rs("SUIC") = True Then Response.Write "checked=checked"%>></td>
<td nowrap>No<input type=radio name=SUIC value=0 <%If rs("SUIC") = False Then Response.Write "checked=checked"%>></td></tr>
</table>
<p><b>Scoring</b></p>
<table border=0 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td colspan=2>1. PHQ-2 (Questions 1 and 2)</td></tr>
<tr><td width=15></td><td><li>If the patient has a total score on questions 1 and 2 = 3, refer the patient for a consultation with the transplant psychiatrist.<td></tr>
<tr><td colspan=2>2. GAD-2 (Questions 3 and 4)</td></tr>
<tr><td width=15></td><td><li>If the patient has a total score on questions 3 and 4 = 3, refer the patient for a consultation with the transplant psychiatrist.<td></tr>
<tr><td colspan=2>3. AUDIT-C (Questions 5 - 7)</td></tr>
<tr><td width=15></td><td><li>Each item has a score corresponding to it in parentheses.
<li>For male patients, a total score of 4 or more indicates problematic alcohol use.
<li>For female patients, a total score of 3 or more indicates problematic alcohol use.
<li>Refer to the transplant psychiatrist if there is problematic alcohol use and there are mental health concerns.<td></tr>
<tr><td colspan=2>4. If the patient circles = 1 of diagnoses in question 8, refer to the transplant psychiatrist.</td></tr>
<tr><td colspan=2>5. If the patient answers yes to <i>either</i> question 9 or question 10, refer the patient for a consultation with the transplant psychiatrist.</td></tr>
</table>
<p><b>Refer to Psychiatry</b>:&nbsp;&nbsp;Yes<input type=radio name=REFP value=1 <%If rs("REFP") = True Then Response.Write "checked=checked"%>>&nbsp;&nbsp;No<input type=radio name=REFP value=0 <%If rs("REFP") = False Then Response.Write "checked=checked"%>></p>
<input type=submit name=btnSubmit value="Save">&nbsp<input type=submit name=btnSubmit value="Delete">
</form>
</body>
</html>
<%rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing

Function IfBlankNull(Val)
    If Len(Val) = 0 Then
        IfBlankNull = "null"
    Else
        IfBlankNull = Val
    End If
End Function
%>