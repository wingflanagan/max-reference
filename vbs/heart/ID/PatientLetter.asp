<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
						Dim conn_max,rs,action,MRN,htm,note
					    action = Request.Form("action")
						Set conn_max = Server.CreateObject("ADODB.connection")
						conn_max.open Session("conn_max")

						Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
						MRN = "U"+Replace(rs("HospitalNum"),"-","")

						If Len(action) > 0 Then
							If action = "Print Preview" Then
					    		note = letter()
					    		Response.Write note & "<p style='page-break-before: always'><form action=PatientLetter.asp?ID="+Request("ID")+" method=post>" & _
					    		"<input type=hidden name=note value=" & Chr(34) & note & Chr(34) & "><input type=submit name=action value='Send to Orca'></form></p>"
							Else
								note = Replace(Request("note"),"<img src=../images/UWMedHeart.gif>","<b>UW Medicine Regional Heart Center</b>")
						    	saveNote MRN,note,"TRANO^flex","Transplant Services",Date,0,0,0,0,"",""
								Response.Write "<p align=center><font color=purple><b>NOTE SENT TO ORCA!</b></font></p>"
							End If
						Else
						    LogAccess "heart",Request("ID")
					    	Response.Write "<form action=PatientLetter.asp?ID="+Request("ID")+" method=post target=_blank>" & letter() & _
					    	"<p><input type=submit name=action value='Print Preview'></form>"
					    End If

					Function letter()
					  	htm = "<html><head><title>MAX Letter</title></head><body bgcolor=white style='font:10pt Arial'><center>"
						htm = htm + "<img src=../images/UWMedHeart.gif><br>"
					  	htm = htm + "1959 NE Pacific Street, Box 356171<br>"
					  	htm = htm + "Seattle, Washington 98195-6171<br>"
					  	htm = htm + "Phone 206-598-8181 Fax 206-598-7923<br><br></center>"
					  	htm = htm + CStr(Date) &"<br><br><br>"
					  	htm = htm + rs("FirstName")&" "& rs("LastName")&"<br>"
					  	htm = htm + rs("Address")&" "&rs("Address2")&"<br>"
					  	htm = htm + rs("City")&", "&rs("State")&"  "&rs("Zip")&" "&rs("Zipext")&"<br><br><br><br>"
					  	htm = htm + "Dear "
					  	If rs("Gender")="M" then
					    	htm = htm + "Mr. "
					  	elseif rs("Gender")="F" then
					    	htm = htm + "Ms. "
					  	End If
					  	htm = htm + rs("LastName")&",<br><br>"&_
					    "A review of your medical record shows that you are due for certain immunizations for health maintenance.<br><br>"&_
					    "Vaccination is a critical step in protecting those that are most vulnerable to illness - infants and young children, the elderly, and those with chronic conditions and weakened immune systems.  People with heart disease and those who have suffered stroke are at higher risk for serious problems from certain diseases. Getting vaccinated is an important step in staying healthy.<br><br>"&_
					    "Why Vaccines are Important for You<br><br>"&_
					    "<li>Heart disease can make it harder for you to fight off certain diseases or make it more likely that you will have serious complications from certain diseases.<br>"&_
					    "<li>Immunization provides the best protection against vaccine-preventable diseases.<br>"&_
					    "<li>Vaccines are one of the safest ways for you to protect your health, even if you are taking prescription medications. Vaccine side effects are usually mild and go away on their own. Severe side effects are very rare.<br>"&_
					    "<li>Some vaccine-preventable diseases, like the flu, can increase the risk of another heart attack.<br><br>"&_
					    "In addition to previously requested outpatient studies and after reviewing your serology results, we are requesting these immunizations.<br><br>"
					    If Len(action) = 0 Then
					    	htm = htm & "<input type=checkbox value=1 name=Hep> Hepatitis A/B vaccine (non-responder series) (Twinrix) - given at 0-1-6 months.<br>"&_
							"<textarea rows=4 cols=80 name=cHep style='font:10pt Arial'></textarea><br>"&_
					    	"<input type=checkbox value=1 name=Tet> Tetanus/Diphtheria/Pertussis vaccine (Tdap) - This vaccine is required if the last vaccine was more than 10 years ago.<br>"&_
					    	"<input type=checkbox value=1 name=Pre> Prevnar vaccine - Prevnar vaccine followed by a Pneumovax 2 months later. If has received a Pneumovax in lifetime, please wait 5 years after the last Pneumovax to administer the next Pneumovax if the Prevnar is given.<br>"&_
							"<textarea rows=4 cols=80 name=cPre style='font:10pt Arial'></textarea><br>"&_
					    	"<input type=checkbox value=1 name=Shi> Shingrix (Shingles vaccine) - This is required for ages 50 or older Shingrix vaccine is a two dose series given at 0 & 2-6.<br>"&_
							"<textarea rows=4 cols=80 name=cShi style='font:10pt Arial'></textarea><br>"&_
					    	"<input type=checkbox value=1 name=Mmr> MMR (Measles/Mumps/Rubella) We recommend to getting one dose of MMR vaccine.<br>"&_
					    	"<input type=checkbox value=1 name=Inf> Influenza vaccine - Required annually."
					    Else
						    If Request("Hep") = 1 Then htm = htm & "<li>Hepatitis A/B vaccine (non-responder series) (Twinrix) - given at 0-1-6 months.<br>" & Replace(Request("cHep"),vbcrlf,"<br>")
						    If Request("Tet") = 1 Then htm = htm & "<li>Tetanus/Diphtheria/Pertussis vaccine (Tdap) - This vaccine is required if the last vaccine was more than 10 years ago.<br>"
						    If Request("Pre") = 1 Then htm = htm & "<li>Prevnar vaccine - Prevnar vaccine followed by a Pneumovax 2 months later. If has received a Pneumovax in lifetime, please wait 5 years after the last Pneumovax to administer the next Pneumovax if the Prevnar is given.<br>" & Replace(Request("cPre"),vbcrlf,"<br>")
						    If Request("Shi") = 1 Then htm = htm & "<li>Shingrix (Shingles vaccine) - This is required for ages 50 or older Shingrix vaccine is a two dose series given at 0 & 2-6.<br>" & Replace(Request("cShi"),vbcrlf,"<br>")
						    If Request("Mmr") = 1 Then htm = htm & "<li>MMR (Measles/Mumps/Rubella) We recommend to getting one dose of MMR vaccine.<br>"
						    If Request("Inf") = 1 Then htm = htm & "<li>Influenza vaccine - Required annually."
					    End If
						htm = htm & "<p>If you have any questions please call our clinic at 206-598-0468.<br><br>"&_
						"Thank you,<br><br>"&_
						"Kara Britten, RN BSN"
					  	letter = htm
					End Function

					rs.Close
					Set rs = Nothing
					conn_max.Close
					Set conn_max = Nothing
%>