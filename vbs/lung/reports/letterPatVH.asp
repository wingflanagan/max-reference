<%Option Explicit

If Request("btnSubmit") = "Print Preview" Then
  Response.Write Request("htm") & "<table style='font:10pt Arial' border=1 cellpadding=2 cellspacing=0>" & _
  "<tr><td><b>Vaccine</td><td align=center><b>Date Received</td><td align=center><b>Date Received</td><td align=center><b>Date Received</td><td align=center><b>Date Received</td></tr>" & _
  "<tr><td>Hepatitis A</td><td align=center>" & Request("HepA11") & "</td><td align=center>" & Request("HepA12") & "</td><td align=center>" & Request("HepA13") & "</td><td align=center>" & Request("HepA14") & "</td></tr>" & _
  "<tr><td>Hepatitis B</td><td align=center>" & Request("HepB11") & "</td><td align=center>" & Request("HepB12") & "</td><td align=center>" & Request("HepB13") & "</td><td align=center>" & Request("HepB14") & "</td></tr>" & _
  "<tr><td>Hepatitis A/B (Twinrix)</td><td align=center>" & Request("HepAB11") & "</td><td align=center>" & Request("HepAB12") & "</td><td align=center>" & Request("HepAB13") & "</td><td align=center>" & Request("HepAB14") & "</td></tr>" & _
  "<tr><td align=center>&nbsp;</td><td align=center>" & Request("HepAB21") & "</td><td align=center>" & Request("HepAB22") & "</td><td align=center>" & Request("HepAB23") & "</td><td align=center>" & Request("HepAB24") & "</td></tr>" & _
  "<tr><td>Tdap (Tetanus/Diptheria/Pertussis)</td><td align=center>" & Request("Tdap11") & "</td><td align=center>" & Request("Tdap12") & "</td><td align=center>" & Request("Tdap13") & "</td><td align=center>" & Request("Tdap14") & "</td></tr>" & _
  "<tr><td align=center>&nbsp;</td><td align=center>" & Request("Tdap21") & "</td><td align=center>" & Request("Tdap22") & "</td><td align=center>" & Request("Tdap23") & "</td><td align=center>" & Request("Tdap24") & "</td></tr>" & _
  "<tr><td>Pneumococcal (Pneumovax 23)</td><td align=center>" & Request("Pneum2311") & "</td><td align=center>" & Request("Pneum2312") & "</td><td align=center>" & Request("Pneum2313") & "</td><td align=center>" & Request("Pneum2314") & "</td></tr>" & _
  "<tr><td>Pneumococcal Conjugate (Prevnar 13)</td><td align=center>" & Request("Pneum1311") & "</td><td align=center>" & Request("Pneum1312") & "</td><td align=center>" & Request("Pneum1313") & "</td><td align=center>" & Request("Pneum1314") & "</td></tr>" & _
  "<tr><td align=center>&nbsp;</td><td align=center>" & Request("Pneum1321") & "</td><td align=center>" & Request("Pneum1322") & "</td><td align=center>" & Request("Pneum1323") & "</td><td align=center>" & Request("Pneum1324") & "</td></tr>" & _
  "<tr><td>Zoster (Shingles)</td><td align=center>" & Request("Zoster11") & "</td><td align=center>" & Request("Zoster12") & "</td><td align=center>" & Request("Zoster13") & "</td><td align=center>" & Request("Zoster14") & "</td></tr>" & _
  "<tr><td align=center>&nbsp;</td><td align=center>" & Request("Zoster21") & "</td><td align=center>" & Request("Zoster22") & "</td><td align=center>" & Request("Zoster23") & "</td><td align=center>" & Request("Zoster24") & "</td></tr>" & _
  "<tr><td>Influenza (most recent only)</td><td align=center>" & Request("Influenza11") & "</td><td align=center>&nbsp;</td><td align=center>&nbsp;</td><td align=center>&nbsp;</td></tr>" & _
  "</table></body></html>"
Else
  Dim conn_max,rs,MRN,Title,Address,htm
  Set conn_max = CreateObject("ADODB.Connection")
  conn_max.Open Session("conn_max")

  Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
  MRN = "U"&Replace(rs("HospitalNum"),"-","")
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
  htm = "<html><body bgcolor=white style='font:10pt Arial'>"
  htm = htm & "<table cellpadding=1 cellspacing=0 style='font:10pt Arial'>"
  htm = htm & "<tr valign=top><td width='60%'>"&FormatDateTime(Date,1)&"</td><td width='40%'><img src=UWMedicine.gif></td></tr>"
  htm = htm & "<tr><td></td><td style='font:12pt Arial'><b>Department of Surgery</td></tr>"
  htm = htm & "<tr><td></td><td><b>Pre-Lung Transplant Program</b>"
  htm = htm & "<br>University of Washington Medical Center"
  htm = htm & "<br>1959 NE Pacific Street, Box 356175"
  htm = htm & "<br>Seattle, WA 98195"
  htm = htm & "<br>Phone: (206) 598-5277<br>Fax: (206) 598-3425"
  htm = htm & "</table>"
  htm = htm &"<br>"&rs("FirstName") & " " & rs("LastName")
  htm = htm &"<br>"&rs("Address")
  If Len(rs("Address2")) > 0 Then htm = htm &"<br>"&rs("Address2")
  htm = htm &"<br>"&rs("City")&", "&rs("State")&"  "&rs("Zip")
  htm = htm &"<br><br>Dear "&Title&" "&rs("LastName")&","
  htm = htm &"<br><br>In preparation for your upcoming appointment with the University of Washington Medical Center (UWMC) Lung Transplant Clinic, it is important to accurately document your vaccination history."
  htm = htm &"<br><br>Please complete the attached form with the help of you primary care provider and bring it to your appointment.  If we have been able to obtain any records of your vaccinations, the dates will already be entered in the attached graph."
  htm = htm &"<br><br>If your local provider is able to print a full report of your vaccination history that would also be helpful as it will contain more details regarding the specific vaccines you have received."
  htm = htm &"<br><br><b>Please do NOT request any vaccines from your providers at this time as we have a specific vaccine schedule we will provide for you based on vaccines you have received in the past.</b>"
  htm = htm &"<br><br>After your UW Medicine Lung Transplant Clinic visit, our recommendations for obtaining vaccinations will be made based upon your medical history, lab values, and dates of your previous injections."
  htm = htm &"<br><br>We appreciate your help with this important part of your medical history. Please contact us if you have any questions!"
  htm = htm &"<br><br>Sincerely,"
  htm = htm &"<br><br>Lung Transplant Team</p>"
  htm = htm &"<p style='page-break-before: always'>"
  htm = htm &rs("FirstName") & " " & rs("LastName")
  htm = htm &"<br>UWMC# " & MRN
  htm = htm &"<br><br>Date Completed: __________________<p/>"
  Response.Write htm
  Response.Write "<form action=letterPatVH.asp method=post>" & _
  "<table style='font:10pt Arial' border=1 cellpadding=2 cellspacing=0>" & _
  "<tr><td><b>Vaccine</td><td><b>Date Received</td><td><b>Date Received</td><td><b>Date Received</td><td><b>Date Received</td></tr>" & _
  "<tr><td>Hepatitis A</td>" & Immuniz(MRN,"HepA","HEPATITIS A %","HEPATITIS A","") & "</tr>" & _
  "<tr><td>Hepatitis B</td>" & Immuniz(MRN,"HepB","HEPATITIS B%","","") & "</tr>" & _
  "<tr><td>Hepatitis A/B (Twinrix)</td>" & Immuniz(MRN,"HepAB","%HEP A%HEP B%","%hepatitis A%hepatitis B%","%HEPA%HEPB%") & "</tr>" & _
  "<tr><td>Tdap (Tetanus/Diptheria/Pertussis)</td>" & Immuniz(MRN,"Tdap","%TDAP%","","") & "</tr>" & _
  "<tr><td>Pneumococcal (Pneumovax 23)</td>" & Immuniz(MRN,"Pneum23","%PNEUMOCOCCAL%23%","","") & "</tr>" & _
  "<tr><td>Pneumococcal Conjugate (Prevnar 13)</td>" & Immuniz(MRN,"Pneum13","%PNEUMOCOCCAL%13%","","") & "</tr>" & _
  "<tr><td>Zoster (Shingles)</td>" & Immuniz(MRN,"Zoster","%ZOSTER%","","") & "</tr>" & _
  "<tr><td>Influenza (most recent only)</td>" & Immuniz(MRN,"Influenza","%INFLUENZA%","","") & "</tr>" & _
  "</table></body></html>"
  rs.Close
  Set rs = Nothing
  conn_max.Close
  Set conn_max = Nothing%>
  <br><input type="hidden" name="htm" value="<%=htm%>">
  <input type=submit name=btnSubmit value='Print Preview'></form>
  <%
End If

Function Immuniz(MRN,vacType,Immuniz1,Immuniz2,Immuniz3)
	Dim rs1,rw,dt,vac,pImmuniz,dtOrd
	If Immuniz1 = "%INFLUENZA%" Then dtOrd = " desc"
	Set rs1 = conn_max.Execute("SELECT Immuniz,ImmunizDt=cast(convert(char(11),ImmunizDt,113) as datetime),ImmunizDose" & _
	" FROM Immuniz" & _
	" WHERE MRN = '" & MRN & "'" & _
	" AND (Immuniz like '" & Immuniz1 & "' Or Immuniz like '" & Immuniz2 & "' Or Immuniz like '" & Immuniz3 & "')" & _
	" AND Status = 'Given'" & _
	" ORDER BY Immuniz,ImmunizDt" & dtOrd)
    If Not rs1.EOF Then
    	rw = 1
    	Do While Not rs1.EOF
    		If dt > 0 And rs1("Immuniz") <> pImmuniz Then
    			rw = rw + 1
    			dt = 0
    			vac = vac & "</tr><tr><td></td>"
    		End If
    		dt = dt + 1
    		If Immuniz1 = "%INFLUENZA%" And dt > 1 Then
    			'skip
    		Else
    			vac = vac & "<td align=center><input type=text size=9 name=" & vacType & rw & dt & " value='" & rs1("ImmunizDt") & "'></td>"
    		End If
    		pImmuniz = rs1("Immuniz")
    		rs1.MoveNext
    	Loop
    Else
    	vac = "<td>&nbsp;</td>"
    End If
	rs1.Close
	Set rs1 = Nothing
	Immuniz = vac
End Function
%>