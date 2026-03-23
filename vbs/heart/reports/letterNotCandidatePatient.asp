<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
						<%Dim conn_max,rs,action,htm,note
					    action = Request.Form("action")
						Set conn_max = Server.CreateObject("ADODB.connection")
						conn_max.open Session("conn_max")
						Function letterHead()
					  		htm = "<html><head><title>MAX Letter</title></head><body bgcolor=white style='font:10pt Arial'><center>"
					  		If action = "Send to Orca" Then
					    		htm = htm + "<b>UW Medicine Regional Heart Center</b><br>"
					  		Else
					    		htm = htm + "<img src=../images/UWMedHeart.gif><br>"
					  		End If
					  		htm = htm + "1959 NE Pacific Street, Box 356171<br>"
					  		htm = htm + "Seattle, Washington 98195-6171<br>"
					  		htm = htm + "Phone 206-598-8181 Fax 206-598-7923<br><br></center>"
					  		htm = htm + FormatDateTime(Date,1) &"<br><br>"
					  		htm = htm + rs("FirstName")&" "& rs("LastName")&"<br>"
					  		htm = htm + rs("Address")&" "&rs("Address2")&"<br>"
					  		htm = htm + rs("City")&", "&rs("State")&"  "&rs("Zip")&"<br><br>"
					  		htm = htm + "Dear "
					  		If rs("Gender")="M" then
					    		htm = htm + "Mr. "
					  		ElseIf rs("Gender")="F" then
					    		htm = htm + "Ms. "
					  		End If
					  		htm = htm + rs("LastName")&",<br><br>"
					  		letterHead = htm
						End Function
						Set rs = conn_max.Execute("SELECT c.Committee,d.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),d.LastName,d.FirstName,d.Gender,d.Address,d.Address2,d.City,d.State,d.Zip" & _
						" FROM WorkupHeart w,max_adm.HeartCommitteeConf c,PatientDemographic d" & _
						" WHERE w.ReferralID = " & Request.QueryString("ReferralID") & _
						" AND w.ReferralID = c.ReferralID" & _
						" AND c.Committee = (SELECT MAX(c1.Committee) FROM max_adm.HeartCommitteeConf c1 WHERE c.ReferralID = c1.ReferralID)" & _
						" AND w.PatientID = d.PatientID")
						If rs.EOF Then
							Response.Write "<p><font color=red><b>Must enter a Conference Date on Tx Committee screen.</p>"
							Response.End
						End If
						If Len(action) > 0 Then
					    	note = letterHead()
					    	note = note + Replace(Request("body"),vbCrLf,"<BR>")
							If action = "Print Preview" Then
					    		note = note & "<p style='page-break-before:always'><form action=letterNotCandidatePatient.asp?ReferralID="+Request("ReferralID")+" method=post>" & _
					    		"<input type=hidden name=body value=" & Chr(34) & Request("body") & Chr(34) & ">" & _
					    		"<input type=submit name=action value='Send to Orca'></form></p></body></html>"
								Response.Write note
							Else
						    	saveNote rs("MRN"),note & "<br></body></html>","TRANO^flex","Transplant Services",Date,0,0,0,0,"",""
								Response.Write "<p align=center><font color=purple><b>NOTE SENT TO ORCA!</b></font></p>"
							End If
						Else
						    LogAccess "heart",rs("PatientID")
					    	Response.Write letterHead()
					    	Response.Write "<form action=letterNotCandidatePatient.asp?ReferralID="+Request("ReferralID")+" method=post target=_blank>"
					    	%>
<textarea style='font:10pt Arial' rows=21 cols=120 name="body">This letter is to inform you that your case was presented to the Cardiac Transplant Selection Committee on <%=FormatDateTime(rs("Committee"),1)%>. Based on the program's selection criteria, it was determined that, unfortunately, we will not be able to place you on the heart transplant waitlist at the University of Washington Medical Center. This is due to [reasons for not listing].

Please be aware that there are other transplant centers in the United States that may be available to you. If you would like us to provide a referral, or to send your medical records to another transplant facility, please let us know. However, we do recommend that you continue to see your primary care provider for regular health maintenance visits, and your cardiologist for follow-up on your heart disease.

Attached is a letter from the United Network for Organ Sharing (UNOS). This letter describes the services, resources and information offered to patients by UNOS and the Organ Procurement and Transplantation Network. Please do not hesitate to contact the heart transplant office with any questions or concerns at 206-598-8181.

Yours truly,



[Cardiologist], MD
Cardiac Transplant Service</textarea>
							<br><input type=submit name=action value='Print Preview'></form></body></html>
						<%End If
						rs.Close
						Set rs = Nothing
						conn_max.Close
						Set conn_max = Nothing%>