<%Option Explicit%>
<html>
<body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs
Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")
Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))%>
<table width=670 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td align=center><img src=/vbs/images/uwmed-logo.gif></td></tr>
<tr><td align=center style='font:11pt Arial'><b>Physical Activity and Exhaustion Questionnaire</td></tr>
<tr><td align=center><b><%=rs("LastName")%>, <%=rs("FirstName")%>&nbsp;<%=rs("MiddleName")%>&nbsp;&nbsp;&nbsp;U<%=Replace(rs("HospitalNum"),"-","")%></td></tr>
<tr><td align=center><b><%=Date%></td></tr>
</table>
<%rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing%>
<p>For each activity listed below, please check 'Yes' if you are able to perform the task or 'No' if you are not.
<br>Your responses should be for an "average" day during the past week.  Please respond to all items.
<table width=670 border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td colspan=2><b>Can you:</td></tr>
<tr><td>1. Take care of yourself, that is, eating, dressing, bathing, or using the toilet?</td><td nowrap><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>2. Walk indoors, such as around your house?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>3. Walk a block or 2 on level ground?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>4. Climb a flight of stairs or walk up a hill?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>5. Run a short distance?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>6. Do light work around the house like dusting or washing dishes?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>7. Do moderate work around the house like vacuuming, sweeping floors, or carrying in groceries?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>8. Do heavy work around the house scrubbing floors, or lifting or moving heavy furniture?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>9. Do yardwork like raking leaves, weeding, or pushing a power mower?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>10. Have sexual relations?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>11. Participate in moderate recreational activities like golf, bowling, dancing, doubles tennis, or throwing a baseball or football?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
<tr><td>12. Participate in strenuous sports like swimming, singles tennis, football, basketball, or skiing?</td><td><input type=radio>Yes <input type=radio>No</td></tr>
</table><br>
<table width=400 border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td colspan=2><b>How many days in the last week did you feel this way?</td></tr>
<tr><td>1. I felt that everything I did was an effort.</td><td width=35><input type=text size=1></td></tr>
<tr><td>2. I could not get going.</td><td><input type=text size=1></td></tr>
</table><br>
<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
<tr><td><b>Weight loss > 10 pounds in the preceding year?</td><td><input type=radio>Yes <input type=radio>No</td><td>If yes,<input type=radio>Intentional <input type=radio>Unintentional</td></tr>
</table>
</body>
</html>