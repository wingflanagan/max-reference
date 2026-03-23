<html><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs,rsf,rsm,rsa,Title,Address,htm

Set conn_max = Server.CreateObject("ADODB.connection")
conn_max.open Session("conn_max")

Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
If Not rs.EOF Then
  Set rsf = conn_max.Execute("SELECT LastName,FirstName" & _
  " FROM OtherContacts" & _
  " WHERE PatientID = " & Request("ID") & _
  " AND Relationship = 'Father'")
  Set rsm = conn_max.Execute("SELECT LastName,FirstName" & _
  " FROM OtherContacts" & _
  " WHERE PatientID = " & Request("ID") & _
  " AND Relationship = 'Mother'")
  If rs("Gender")="M" Then
    Title = "Mr."
  ElseIf rs("Gender")="F" Then
    Title = "Ms."
  Else
    Title = ""
  End If
  If Len(rs("Address2")) > 0 Then
    Address = rs("Address") & ", " & rs("Address2")
  Else
    Address = rs("Address")
  End If
  htm = "<table style='font:10pt Arial'>"
  htm = htm & "<tr valign=top><td width='55%'>"&FormatDateTime(Date,1)&"</td><td width='45%'><img src=/vbs/images/uwmed-logo.gif></td></tr>"
  htm = htm & "<tr><td></td><td><b>Pre-Lung Transplant Program</b>"
  htm = htm & "<br>1959 NE Pacific Street, Box 356310"
  htm = htm & "<br>Seattle, WA 98195-6410"
  htm = htm & "<br>Phone: (206) 598-5277"
  htm = htm & "<br>Fax: (206) 598-3425"
  htm = htm & "</td></tr></table>"
  If Not rsf.EOF Then htm = htm & "<br>"&rsf("FirstName") & " " & rsf("LastName")
  If Not rsm.EOF Then htm = htm & "<br>"&rsm("FirstName") & " " & rsm("LastName")
  htm = htm & "<br>"&rs("FirstName") & " " & rs("LastName")
  htm = htm & "<br>"&rs("Address")
  If Len(rs("Address2")) > 0 Then htm = htm & "<br>"&rs("Address2")
  htm = htm & "<br>"&rs("City")&", "&rs("State")&" "&rs("Zip")
  htm = htm & "<br><br>RE: Appointment Reminder"
  htm = htm & "<br><br>Dear "
  If Not rsf.EOF Then
    If rsm.EOF Then
      htm = htm & rs("FirstName")&" and Mr. "&rsf("LastName")
    ElseIf rsf("LastName") = rsm("LastName") Then
      htm = htm & rs("FirstName")&", Mr. and Mrs. "&rsf("LastName")
    Else
      htm = htm & rs("FirstName")&", Mr. "&rsf("LastName")&" and Mrs. "&rsm("LastName")
    End If
  ElseIf Not rsm.EOF Then
    htm = htm & rs("FirstName")&" and Mrs. "&rsm("LastName")
  Else
    htm = htm &Title&" "&rs("LastName")
  End If
  htm = htm & ","
  htm = htm & "<br><br>We are writing to provide you a summary of your upcoming appointments at the University of Washington Medical Center (UWMC).  Please see your schedule below:"
  htm = htm & "<br><br><b>Appointment Date:</b>" & _
  "<br><br><table style='font:10pt Arial;font-weight:bold'>"

  Set rsa = conn_max.Execute("SELECT * FROM LungFUApptEvents" & _
  " WHERE ReferralID = " & Request("Referral") & _
  " ORDER BY EventDate,EventTime")
  Do While Not rsa.EOF
    If rsa("EventDate") = "9999-12-31" Then
      EventDate = ""
    Else
      EventDate = FormatDateTime(rsa("EventDate"),2)
    End If
    htm = htm & "<tr valign=top><td nowrap>"&EventDate&" "&rsa("EventTime")&"&nbsp;&nbsp;&nbsp;</td><td>"&rsa("EventDesc")&"</td></tr>"
    rsa.MoveNext
  Loop
  rsa.Close
  Set rsa = Nothing

  htm = htm & "</table><br>** Please be sure to <b>arrive 15 minutes prior</b> to your appointment time to allow for check-in." & _
  "<br>** Bring your full <b>medication list</b> so that you can update your list during your appointment." & _
  "<br><br>Please feel free to contact us at <b>206-598-5277</b> if you have any questions or if you need to make any changes to your appointments.  We look forward to seeing you at your upcoming visit."
  htm = htm & "<br><br>Sincerely," & _
  "<br><br><br>Lung Transplant Team"
  Response.Write htm
  rsf.Close
  Set rsf = Nothing
  rsm.Close
  Set rsm = Nothing
End If
rs.Close
Set rs = Nothing
conn_max.Close
Set conn_max = Nothing
%>
</body></html>