<%Option Explicit%>
<html>
	<body bgcolor=white>
					<%
					Dim conn_max,rs,rs1,pp,ppc,note
					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

                    Set rs = conn_max.Execute("SELECT VaccHepA=isnull(i.VaccHepA,''),VaccHepB=isnull(i.VaccHepB,''),d.*" & _
                    " FROM IDClinical i,PatientDemographic d" & _
				    " WHERE i.PatientID = "&Request("ID") & _
				    " AND i.PatientID = d.PatientID")

				    Set rs1 = conn_max.Execute("SELECT * FROM qPhysicians WHERE PatientID = "&Request("ID")&" ORDER BY Referring desc,PhysicianID desc")
				    If rs1.EOF Then
				        Response.Write "<p align=center><font color=red><b>No Physician found.  Add on Providers screen.</p>"
				    Else
						If rs("Gender") = "M" Then
						  pp = "he"
						  ppc = "He"
						Else
						  pp = "she"
						  ppc = "She"
						End If
						If Len(Request.Form("action")) = 0 Then
					    	note = note &"<form action=letterHepVaccine.asp?ID="&Request("ID")&" method=post><input type=submit name=action value='Print Preview'><br><br>"
					    End If
						note = note &"<table style='font:10pt Arial'>"
						note = note &"<tr><td width='60%'></td>"
						note = note &"<td width='40%'><img src='UWMedicine.gif'></td></tr>"
						note = note &"<tr><td></td><td style='font:12pt Arial'><b>Department of Surgery</td></tr><tr></tr>"
						note = note &"<tr valign=top><td>"&FormatDateTime(Date,1)&"</td><td><b>Pre-Lung Transplant Program</b>"
						note = note &"<br>University of Washington Medical Center"
						note = note &"<br>1959 NE Pacific Street, Box 356175"
						note = note &"<br>Seattle, WA 98195-6175"
						note = note &"<br>Phone: (206) 598-5277<br>Fax: (206) 598-3425"
						note = note &"</table><br>"
						note = note &"<div style='font:10pt Arial'>"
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
						note = note &"<br>Re: "&rs("FirstName")&" "& rs("LastName")
						note = note &"<br>DOB: "&rs("DOB")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear Dr. "&rs1("LName")&","
					    note = note &"<br><br>"
						If Len(Request.Form("action")) = 0 Then
							If (rs("VaccHepA")="" Or rs("VaccHepA")="No") And (rs("VaccHepB")="" Or rs("VaccHepB")="No") Then
								note = note &"<textarea rows=27 cols=80 name=eBody>As part of "&rs("FirstName")&"'s lung transplant work up, we are requesting "&pp&" complete an immunization series for both Hepatitis A and B."
                        		note = note &vbcrlf
                        		note = note &vbcrlf&"The UW Medicine transplant infectious disease team recommends giving extra Hepatitis B in the series to assist in achieving an immune status."
                        		note = note &vbcrlf
								note = note &vbcrlf&"Please schedule the injections as follows:"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#1 Twinrix (Hepatitis A & B combination) at ""0"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#2 Twinrix (Hepatitis A & B combination) at ""1"" month"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#3 Hepatitis B only (double dose at 40 mcg) at ""2"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#4 Twinrix (Hepatitis A & B combination) at ""6"" months."
                        		note = note &vbcrlf
								note = note &vbcrlf&"If you are not able to accommodate these vaccines, please notify me."
                        		note = note &vbcrlf
								note = note &vbcrlf&"Some clinics have reported being unable to obtain Twinrix vaccines. If this is the case, we recommend giving the Hepatitis A and B as separate vaccines, with a double dose of Hepatitis B at each injection, as follows:"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#1 Hepatitis A and Hepatitis B at 40 mcg at ""0"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#2 Hepatitis B at 40 mcg at ""1"" month"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#3 Hepatitis A and Hepatitis B at 40 mcg at ""6"" months"
							ElseIf rs("VaccHepA")="Yes" And (rs("VaccHepB")="" Or rs("VaccHepB")="No") Then
								note = note &"<textarea rows=27 cols=80 name=eBody>As part of "&rs("FirstName")&"'s lung transplant work up, we are requesting "&pp&" complete an immunization series for Hepatitis B."
                        		note = note &vbcrlf
                        		note = note &vbcrlf&"The UW Medicine transplant infectious disease team recommends giving extra Hepatitis B in the series to assist in achieving an immune status."
                        		note = note &vbcrlf
								note = note &vbcrlf&"Please schedule the injections as follows:"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#1 Twinrix (Hepatitis B) at ""0"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#2 Twinrix (Hepatitis B) at ""1"" month"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#3 Hepatitis B (double dose at 40 mcg) at ""2"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#4 Twinrix (Hepatitis B) at ""6"" months."
                        		note = note &vbcrlf
								note = note &vbcrlf&"If you are not able to accommodate these vaccines, please notify me."
                        		note = note &vbcrlf
								note = note &vbcrlf&"Some clinics have reported being unable to obtain Twinrix vaccines. If this is the case, we recommend giving a double dose of Hepatitis B at each injection, as follows:"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#1 Hepatitis B at 40 mcg at ""0"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#2 Hepatitis B at 40 mcg at ""1"" month"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#3 Hepatitis B at 40 mcg at ""6"" months"
							ElseIf rs("VaccHepB")="Yes" And (rs("VaccHepA")="" Or rs("VaccHepA")="No") Then
								note = note &"<textarea rows=16 cols=80 name=eBody>As part of "&rs("FirstName")&"'s lung transplant work up, we are requesting "&pp&" complete an immunization series for Hepatitis A."
                        		note = note &vbcrlf
								note = note &vbcrlf&"Please schedule the injections as follows:"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#1 Twinrix (Hepatitis A) at ""0"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#2 Twinrix (Hepatitis A) at ""1"" month"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#3 Twinrix (Hepatitis A) at ""6"" months."
                        		note = note &vbcrlf
								note = note &vbcrlf&"If you are not able to accommodate these vaccines, please notify me."
                        		note = note &vbcrlf
								note = note &vbcrlf&"#1 Hepatitis A at 40 mcg at ""0"" months"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#2 Hepatitis A at 40 mcg at ""6"" months"
							ElseIf rs("VaccHepA")="Yes" And rs("VaccHepB")="Yes" Then
								note = note &"<textarea rows=17 cols=80 name=eBody>"&rs("FirstName")&" "&rs("LastName")&" previously completed her Hepatitis A and B vaccine series however "&pp&" still does not have immunity to Hepatitis B.  "&ppc&" does have immunity to Hepatitis A."
                        		note = note &vbcrlf
								note = note &vbcrlf&"The UW Medicine transplant infectious disease team recommends repeating the Hepatitis B series giving a ""double dose"" of Hepatitis B, 40 mcg, with each injection to assist in achieving an immune status.  This can be done as an accelerated series as follows:"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#1 40 mcg IM at ""0"" weeks"
								note = note &vbcrlf&"#2 40 mcg IM at ""1"" week later"
								note = note &vbcrlf&"#3 40 mcg IM at ""3"" weeks after the first injection"
                        		note = note &vbcrlf
								note = note &vbcrlf&"* We would check for immunity one month after the 3rd injection, then a booster should be given:"
                        		note = note &vbcrlf
								note = note &vbcrlf&"#4 40 mcg at 6 months from the first injection."
							End If
							note = note &"</textarea>"
						Else
                        	note = note &Replace(Request("eBody"),vbcrlf,"<br>")
						End If
                        note = note &"<br>"
				        note = note &"<br>Thank you for your help with this."
				        note = note &"<br>"
				        note = note &"<br>Please notify me if you have any questions or if you cannot accommodate these injections."
				        note = note &"<br>"
				        note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
					    note = note &"<br>Amy Baker, RN"
						note = note &"<br>Pre Lung Transplant Coordinator"
						note = note &"<br>University of Washington Medical Center"
						note = note &"<br>Phone 206-598-1790"
						If Len(Request.Form("action")) = 0 Then
					    	note = note &"<br><br><input type=submit name=action value='Print Preview'></form>"
					    End If
						note = note & "</div>"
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