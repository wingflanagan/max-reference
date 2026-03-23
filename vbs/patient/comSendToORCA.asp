<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>
	<body bgcolor=white>
					<%
					Dim conn_max
					Dim UserRS,UserRS1
					Dim objRS,objRS1
					Dim patno,note

					Function newstrAnd(str)
					newstrAnd = Replace(replace(Replace(str, "&quot;" , "''"), "&", " and "), "#", "Number ")
					newstrAnd = Replace(newstrAnd,vbcrlf,"<br>")
					End Function

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					Set UserRS = conn_max.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set UserRS1 = conn_max.Execute("SELECT * FROM "&Request("app")&"Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

					Set objRS = conn_max.Execute("EXEC qpagePatientInfo @ID = " & Request("ID"))

					Set objRS1 = conn_max.Execute("SELECT * FROM "&Request("app")&"Communication WHERE ComID = " & Request("comId"))

					patno = Replace(objRS("HospitalNum"),"-","")
					patno = "U"&Replace(patno,"#","")

					conn_max.Execute("UPDATE Communication SET SendToORCA = '"&Now()&"' WHERE ComID = "&Request("comId"))

							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" "&patno
							If objRS("PatientType")= "Infectious Disease" then
							note = note & "<br>Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Allergy and Infectious Diseases - Outpatient Record"
							Else
							note = note & "<br>Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							End If
							note = note & "<br>Service Date: "&objRS1("ComDate")
							note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")&" on "&Date

							note = note & "<p><br>"&newstrAnd(objRS1("Message"))

							note = note &"<br><br><br><b>Signature Line</b>"
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")

							If objRS("PatientType")= "Infectious Disease" then
							note = note &"<br>Division of Allergy and Infectious Diseases<br>Box 356423"
							Else
							note = note &"<br>Transplant Services<br>Box 356174"
							End If

							note = note & "</html>"

			 If objRS("PatientType")= "Infectious Disease" then
			   saveNote patno,note,"IDOUTP^flex","3-Infect Dis",objRS1("ComDate"),"","","","","",""
			 Elseif UserRS1("Job")="Pharm" then
			   saveNote patno,note,"PHARMOUTP^flex","Transplant Services",objRS1("ComDate"),"","","","","",""
			 Elseif UserRS1("Job")="Dietician" then
			   saveNote patno,note,"TRANO^flex","Transplant Services",objRS1("ComDate"),"","","","","",""
             Else
               saveNote patno,note,"TRANO^flex","Transplant Services",objRS1("ComDate"),"","","","","",""
             End If
             Response.Write "<p style='font:12pt Arial;color:purple'><b>Message sent to ORCA!</p>"

			 UserRS.Close
			 Set UserRS=Nothing
			 UserRS1.Close
			 Set UserRS1=Nothing
			 objRS.Close
			 Set objRS = Nothing
			 objRS1.Close
			 Set objRS1 = Nothing
			 conn_max.Close
			 Set conn_max = Nothing
             %>
	</body>
</html>