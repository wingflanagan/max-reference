<html><body bgcolor=white style='font:10pt Arial'>
<%
Dim conn_max,rs,rsf,rsm,Title,Address,htm

If Request("btnSubmit") <> "Print Preview" Then
  %>
  <form action="xvivoLetter.asp?ID=<%=Request("ID")%>" method=post target=_blank>
  <input type=submit name=btnSubmit value="Print Preview"></form>
  <%
End If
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
  htm = htm & "<tr><td width='55%'></td><td width='45%'><img src=UWMedicine.gif></td></tr>"
  htm = htm & "<tr><td></td><td style='font:12pt Arial'><b>Department of Surgery</td></tr>"
  htm = htm & "<tr><td></td><td><b>Michael S. Mulligan, MD" & _
  "<br><i>Professor of Surgery" & _
  "<br>Director of Lung Transplant Program</i>" & _
  "<br>Chief, Section of Thoracic Surgery" & _
  "<br>UW Medicine Endowed Professor<br>of Lung Transplant Research</b>"
  htm = htm & "<br>University of Washington"
  htm = htm & "<br>1959 NE Pacific Street, Box 356310"
  htm = htm & "<br>Seattle, WA 98195-6410"
  htm = htm & "<br>Phone 206.221.2504/Fax 206.543.0325"
  htm = htm & "</td></tr></table>"
  If Not rsf.EOF Then htm = htm & "<br>"&rsf("FirstName") & " " & rsf("LastName")
  If Not rsm.EOF Then htm = htm & "<br>"&rsm("FirstName") & " " & rsm("LastName")
  htm = htm & "<br>"&rs("FirstName") & " " & rs("LastName")
  htm = htm & "<br>"&rs("Address")
  If Len(rs("Address2")) > 0 Then htm = htm & "<br>"&rs("Address2")
  htm = htm & "<br>"&rs("City")&", "&rs("State")&" "&rs("Zip")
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
  htm = htm & "<br><br>We are about to open a clinical program in XVIVO lung perfusion. This technology will allow us to assess donor organ function, and potentially improve donor organ quality prior to recipient implantation. There is extensive experience in non-US centers and the data from US centers thus far is very encouraging. We anticipate this technology will increase the number of donor organs available for transplant. More importantly, we feel that XVIVO will provide an additional measure of safety for organs of questionable functional status by allowing them to be assessed and tested before their use in patients."
  htm = htm & "<br><br>For now, patients who consent to the use of these organs will be part of a registry study while Federal Drug Administration (FDA) approval for this technology is pending. We feel this will allow us to address challenges that affect our broad geographic region and allow us to compensate for the longer donor preservation times that are inherent to our location in the Pacific Northwest. Transplant candidacy, operative strategy and other clinical decision making will not be affected by participation in the study."
  htm = htm & "<br><br>Each of you will be contacted by a research coordinator to obtain your consent for participation in the study. Uniform participation would empower more rapid completion of the study and provide greater organ access to those who are consented."
  htm = htm & "<br><br>Sincerely,<br><img src='../images/Mulligan Signature.jpg'><br>Michael S. Mulligan, MD" & _
  "<br>Professor of Surgery" & _
  "<br>Director of Lung Transplant Program" & _
  "<br>Chief, Section of Thoracic Surgery" & _
  "<br>UW Medicine Endowed Professor of Lung Transplant Research"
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