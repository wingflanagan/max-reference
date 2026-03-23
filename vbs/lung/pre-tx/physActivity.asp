<%Option Explicit%>
<html>
<head><title>MAX Physical Activity and Exhaustion Scoring</title></head>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs,sql,score
Function sqlStr(str)
    sqlStr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
End Function
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))%>
<table width=635 border=0 cellpadding=0 cellspacing=0 style='font:11pt Arial;color:purple'>
<tr><td><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td>
<td><b><%=rs("PatientType")%></td>
<td><b>DOB <%=rs("DOB")%></td>
<td align=right><input type=button value=Print onclick='window.print();'></input></td></tr>
<tr><td colspan=4><hr noshade size=1></td></tr>
</table>
<%rs.Close
If Request("btnSubmit") = "Save" Then
	If Request("CAN_1") Then score = 2.75
	If Request("CAN_2") Then score = score + 1.75
	If Request("CAN_3") Then score = score + 2.75
	If Request("CAN_4") Then score = score + 5.5
	If Request("CAN_5") Then score = score + 8
	If Request("CAN_6") Then score = score + 2.7
	If Request("CAN_7") Then score = score + 3.5
	If Request("CAN_8") Then score = score + 8
	If Request("CAN_9") Then score = score + 4.5
	If Request("CAN_10") Then score = score + 5.25
	If Request("CAN_11") Then score = score + 6
	If Request("CAN_12") Then score = score + 7.5
    conn_max.Execute("DELETE FROM physActivity WHERE PatientID = "&Request("ID")&" AND ReferralID = "&Request("Referral")&" AND ffpDate = '"&Request("ffpDate")&"'")
    conn_max.Execute("INSERT INTO physActivity (PatientID,ReferralID,ffpDate,CAN_1,CAN_2,CAN_3,CAN_4,CAN_5,CAN_6,CAN_7,CAN_8,CAN_9,CAN_10,CAN_11,CAN_12,weightLoss,weightLossInt,weightLossMeas,DAYS_1,DAYS_2,gripStrength,Score)"&_
    " VALUES ("&Request("ID")&","&Request("Referral")&",'"&Request("ffpDate")&"',"&_
    IfBlankNull(Request("CAN_1"))&","&IfBlankNull(Request("CAN_2"))&","&IfBlankNull(Request("CAN_3"))&","&IfBlankNull(Request("CAN_4"))&","&IfBlankNull(Request("CAN_5"))&","&IfBlankNull(Request("CAN_6"))&","&_
    IfBlankNull(Request("CAN_7"))&","&IfBlankNull(Request("CAN_8"))&","&IfBlankNull(Request("CAN_9"))&","&IfBlankNull(Request("CAN_10"))&","&IfBlankNull(Request("CAN_11"))&","&IfBlankNull(Request("CAN_12"))&","&_
    IfBlankNull(Request("weightLoss"))&","&IfBlankNull(Request("weightLossInt"))&","&IfBlankNull(Request("weightLossMeas"))&","&IfBlankNull(Request("DAYS_1"))&","&IfBlankNull(Request("DAYS_2"))&","&IfBlankNull(Request("gripStrength"))&","&IfBlankNull(score)&")")
End If
Set rs = conn_max.Execute("SELECT * FROM physActivity WHERE PatientID = "&Request("ID")&" AND ReferralID = "&Request("Referral")&" AND ffpDate = '"&Request("ffpDate")&"'")
%>
<form action="physActivity.asp?ID=<%=Request("ID")%>&Referral=<%=Request("Referral")%>&ffpDate=<%=Request("ffpDate")%>" method=post>
<b>Physical Activity and Exhaustion Scoring on <%=Request("ffpDate")%></b><p/>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr bgcolor=lightyellow><td colspan=2><b>Can you:</td></tr>
<tr><td>1. Take care of yourself, that is, eating, dressing, bathing, or using the toilet?</td><td><input type=radio name=CAN_1 value=1 <%If rs("CAN_1") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_1 value=0 <%If rs("CAN_1") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>2. Walk indoors, such as around your house?</td><td><input type=radio name=CAN_2 value=1 <%If rs("CAN_2") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_2 value=0 <%If rs("CAN_2") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>3. Walk a block or 2 on level ground?</td><td><input type=radio name=CAN_3 value=1 <%If rs("CAN_3") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_3 value=0 <%If rs("CAN_3") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>4. Climb a flight of stairs or walk up a hill?</td><td><input type=radio name=CAN_4 value=1 <%If rs("CAN_4") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_4 value=0 <%If rs("CAN_4") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>5. Run a short distance?</td><td><input type=radio name=CAN_5 value=1 <%If rs("CAN_5") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_5 value=0 <%If rs("CAN_5") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>6. Do light work around the house like dusting or washing dishes?</td><td><input type=radio name=CAN_6 value=1 <%If rs("CAN_6") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_6 value=0 <%If rs("CAN_6") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>7. Do moderate work around the house like vacuuming, sweeping floors, or carrying in groceries?</td><td><input type=radio name=CAN_7 value=1 <%If rs("CAN_7") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_7 value=0 <%If rs("CAN_7") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>8. Do heavy work around the house scrubbing floors, or lifting or moving heavy furniture?</td><td><input type=radio name=CAN_8 value=1 <%If rs("CAN_8") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_8 value=0 <%If rs("CAN_8") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>9. Do yardwork like raking leaves, weeding, or pushing a power mower?</td><td><input type=radio name=CAN_9 value=1 <%If rs("CAN_9") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_9 value=0 <%If rs("CAN_9") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>10. Have sexual relations?</td><td><input type=radio name=CAN_10 value=1 <%If rs("CAN_10") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_10 value=0 <%If rs("CAN_10") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>11. Participate in moderate recreational activities like golf, bowling, dancing, doubles tennis, or throwing a baseball or football?</td><td><input type=radio name=CAN_11 value=1 <%If rs("CAN_11") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_11 value=0 <%If rs("CAN_11") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>12. Participate in strenuous sports like swimming, singles tennis, football, basketball, or skiing?</td><td><input type=radio name=CAN_12 value=1 <%If rs("CAN_12") = True Then Response.Write "checked"%>>Yes <input type=radio name=CAN_12 value=0 <%If rs("CAN_12") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td colspan=2><b>Score: <%=rs("Score")%></td></tr>
</table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr bgcolor=lightyellow><td colspan=2><b>How many days in the last week did you feel this way?</td></tr>
<tr><td>1. I felt that everything I did was an effort.</td><td><input type=text name=DAYS_1 maxlength=1 size=1 value="<%=rs("DAYS_1")%>" onkeyup="this.value=this.value.replace(/\D/g,'')"></td></tr>
<tr><td>2. I could not get going.</td><td><input type=text name=DAYS_2 maxlength=1 size=1 value="<%=rs("DAYS_2")%>" onkeyup="this.value=this.value.replace(/\D/g,'')"></td></tr>
</table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td bgcolor=lightyellow><b>Weight loss > 10 pounds in preceding year?</td><td><input type=radio name=weightLoss value=1 <%If rs("weightLoss") = True Then Response.Write "checked"%>>Yes <input type=radio name=weightLoss value=0 <%If rs("weightLoss") <> True Then Response.Write "checked"%>>No</td>
<td>If yes,<input type=radio name=weightLossInt value=1 <%If rs("weightLossInt") = True Then Response.Write "checked"%>>Intentional <input type=radio name=weightLossInt value=0 <%If rs("weightLossInt") <> True Then Response.Write "checked"%>>Unintentional</td></tr>
</table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr bgcolor=lightblue><td align=center><b>To be filled out by Medical Assistant only.</td></tr>
<tr><td>Measured weight loss > 5% of total body weight in preceding year? <input type=radio name=weightLossMeas value=1 <%If rs("weightLossMeas") = True Then Response.Write "checked"%>>Yes <input type=radio name=weightLossMeas value=0 <%If rs("weightLossMeas") <> True Then Response.Write "checked"%>>No</td></tr>
<tr><td>Grip Strength (Dominant Hand): <input type=text name=gripStrength size=2 value="<%=rs("gripStrength")%>" onkeyup="this.value=this.value.replace(/[a-zA-Z]/g,'')">lbs</td></tr>
</table>
<p/><input type=submit name=btnSubmit value="Save">
<%If Request("btnSubmit") = "Save" Then Response.Write "<font size=2 color=purple><b>Save Successful!</b></font>"%>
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