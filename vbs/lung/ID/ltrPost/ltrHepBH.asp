<%Option Explicit%>
<html>
	<body bgcolor=white style='font:10pt Arial'>
					<%
					Dim conn_max,rs,rs1,title,pp,note
					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

                    Set rs = conn_max.Execute("SELECT * FROM IDClinical i,PatientDemographic d" & _
				    " WHERE i.PatientID = "&Request("ID") & _
				    " AND i.PatientID = d.PatientID")

				    Set rs1 = conn_max.Execute("SELECT * FROM qPhysicians" & _
				    " WHERE PatientID = "&Request("ID")&_
				    " AND Inactive = 0" & _
				    " AND PCP = 1" & _
				    " ORDER BY PhysicianID desc")
				    If rs1.EOF Then
				        Response.Write "<p align=center><font color=red><b>No Primary Care Physician found.  Add on Providers screen.</p>"
				    Else
						If rs("Gender") = "M" Then
						  title = "Mr."
						  pp = "he"
						Else
						  title = "Ms."
						  pp = "she"
						End If
						If Len(Request.Form("action")) = 0 Then
					    	note = note &"<form action=ltrHepBH.asp?ID="&Request("ID")&" method=post><input type=submit name=action value='Print Preview'><br><br>"
					    End If
						note = note &"<table style='font:10pt Arial'>"
						note = note &"<tr><td width='60%'></td>"
						note = note &"<td width='40%'><img src='/vbs/images/uwmed-logo.gif'></td></tr>"
						note = note &"<tr><td></td><td style='font:12pt Arial'><b>Department of Surgery</td></tr><tr></tr>"
						note = note &"<tr valign=top><td>"&FormatDateTime(Date,1)&"</td><td><b>Post-Lung Transplant Program</b>"
						note = note &"<br>University of Washington Medical Center"
						note = note &"<br>1959 NE Pacific Street, Box 356175"
						note = note &"<br>Seattle, WA 98195-6175"
						note = note &"<br>Phone: (206) 598-5668<br>Fax: (206) 598-3856"
						note = note &"</table><br>"

						If Len(rs1("Prefixe"))>0 then
					    	note = note &rs1("FName")&" "&rs1("LName")&", "&rs1("Prefixe")
					    Else
					    	note = note &rs1("FName")&" "&rs1("LName")&", MD"
					    End If
					    If Len(rs1("Address1"))>0 then
							note = note &"<br>"&rs1("Address1")&"<br>"&rs1("Address2")
						Else
							note = note &"<br>"&rs1("Address2")
						End If
						note = note &"<br>"&rs1("City")&", "&rs1("State")&"  "&rs1("Zip")
						If Len(rs1("Fax"))>0 then
							note = note &"<br>Fax: "&rs1("Fax")
						End If
						note = note &"<br>"
						note = note &"<br>Re: "&rs("FirstName")&" "&rs("LastName")
						note = note &"<br>DOB: "&rs("DOB")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear Dr. "&rs1("LName")&","
					    note = note &"<br><br>"
						If Len(Request.Form("action")) = 0 Then
							note = note &"<textarea rows=10 cols=80 name=eBody1>As part of "&title&" "&rs("LastName")&"'s lung transplant work up, we are requesting "&pp&" complete an immunization series for Hepatitis B."
                        	note = note &vbcrlf
                        	note = note &vbcrlf&title&" "&rs("LastName")&" "
                        	If rs("VaccHepBHI") = "Yes" Then
                        		note = note &"previously has a history of taking higher dose Prednisone."
                        	Else
                        		note = note &"previously completed a Hepatitis B vaccine series however "&pp&" has not yet acquired immunity to Hepatitis B."
                        	End If
                        	note = note &vbcrlf
                        	If rs("VaccHepBHI") = "Yes" Then
                        		note = note &vbcrlf&"Accordingly, the University of Washington Medical Center (UWMC) Transplant Infectious Disease team recommends repeating the Hepatitis B series giving a ""double dose"" series of Hepatitis B, 40 mcg, with each injection."&vbcrlf
                        	End If
							note = note &vbcrlf&"Please schedule the injections as follows:"
							note = note &"</textarea>"
						Else
                        	note = note &Replace(Request("eBody1"),vbcrlf,"<br>")
						End If
						note = note &"<br><br><table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>" & _
						"<tr><td align=center>Immunization</td><td align=center>Vaccine</td><td align=center>Dose</td><td align=center>Schedule</td><td align=center>Date Due</td></tr>" & _
						"<tr><td align=center>1</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>0 month</td><td align=center>"&rs("VaccHepBHDue1")&"</td></tr>" & _
						"<tr><td align=center>2</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>1 month</td><td align=center>"&rs("VaccHepBHDue2")&"</td></tr>" & _
						"<tr><td align=center>3</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>2 months</td><td align=center>"&rs("VaccHepBHDue3")&"</td></tr>" & _
						"<tr><td align=center>4</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>6 months</td><td align=center>"&rs("VaccHepBHDue4")&"</td></tr>" & _
						"</table><br>"
						If Len(Request.Form("action")) = 0 Then
							note = note &"<textarea rows=9 cols=80 name=eBody2>Please complete and return the attached form as documentation of the vaccination series."
                        	note = note &vbcrlf
							note = note &vbcrlf&"Please schedule the patient for a Hepatitis B titer (Hepatitis B antibody) 1 month after the last injection."
                        	note = note &vbcrlf
							note = note &vbcrlf&"If you are not able to accommodate these vaccines or if you have any questions, please contact our office.   We appreciate your help with coordinating these vaccination series for "&title&" "&rs("LastName")&"."
							note = note &"</textarea>"
						Else
                        	note = note &Replace(Request("eBody2"),vbcrlf,"<br>")
						End If
                        note = note &"<br>"
				        note = note &"<br>Thank you,"
				        note = note &"<br>"
				        note = note &"<br>UWMC Post-Lung Transplant Team"
						If Len(Request.Form("action")) = 0 Then note = note &"<br><br><hr size=1>"
						note = note &"<p style='page-break-before: always'>"
						note = note &"<table style='font:10pt Arial'>"
						note = note &"<tr><td width='60%'></td>"
						note = note &"<td width='40%'><img src='/vbs/images/uwmed-logo.gif'></td></tr>"
						note = note &"<tr><td></td><td style='font:12pt Arial'><b>Department of Surgery</td></tr><tr></tr>"
						note = note &"<tr><td></td><td><b>Post-Lung Transplant Program</b>"
						note = note &"<br>University of Washington Medical Center"
						note = note &"<br>1959 NE Pacific Street, Box 356175"
						note = note &"<br>Seattle, WA 98195-6175"
						note = note &"<br>Phone: (206) 598-5668<br>Fax: (206) 598-3856"
						note = note &"</table><br>"
						note = note &"<b><u>Vaccination Record for:</u></b><br><br>"
						note = note &rs("FirstName")&" "&rs("LastName")
						note = note &"<br>DOB: "&rs("DOB")
						note = note &"<br><br><table border=1 cellpadding=2 cellspacing=0 style='font:10pt Arial'>" & _
						"<tr><td align=center>Immunization</td><td align=center>Vaccine</td><td align=center>Dose</td><td align=center>Schedule</td><td align=center>Date Administered</td></tr>" & _
						"<tr><td align=center>1</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>0 month</td><td>&nbsp</td></tr>" & _
						"<tr><td align=center>2</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>1 month</td><td>&nbsp</td></tr>" & _
						"<tr><td align=center>3</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>2 months</td><td>&nbsp</td></tr>" & _
						"<tr><td align=center>4</td><td align=center>Hepatitis B</td><td align=center>40 mcg</td><td align=center>6 months</td><td>&nbsp</td></tr>" & _
						"</table><br>" & _
						"Please return this completed vaccination record to the University of Washington Medical Center (UWMC) Post-Lung Transplant office at:<br><br>" & _
						"FAX: 206-598-3856<br>Office #: 206-598-5668"
						If Len(Request.Form("action")) = 0 Then
					    	note = note &"<br><br><input type=submit name=action value='Print Preview'></form>"
					    End If
						note = note & "</p>"
						Response.Write note
					End If
					rs.Close
					Set rs = Nothing
					rs1.Close
					Set rs1 = Nothing
					conn_max.Close
					Set conn_max = Nothing
					%>
	</body>
</html>