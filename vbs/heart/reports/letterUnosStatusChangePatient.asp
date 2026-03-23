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
						Set rs = conn_max.Execute("SELECT d.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),d.LastName,d.FirstName,d.Gender,d.Address,d.Address2,d.City,d.State,d.Zip" & _
						" FROM WorkupHeart w,PatientDemographic d" & _
						" WHERE w.ReferralID = " & Request.QueryString("ReferralID") & _
						" AND w.PatientID = d.PatientID")
						If Len(action) > 0 Then
					    	note = letterHead()
					    	note = note + Replace(Request("body"),vbCrLf,"<BR>")
							If action = "Print Preview" Then
					    		note = note & "<p style='page-break-before:always'><form action=letterUnosStatusChangePatient.asp?ReferralID="+Request("ReferralID")+" method=post>" & _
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
					    	Response.Write "<form action=letterUnosStatusChangePatient.asp?ReferralID="+Request("ReferralID")+" method=post target=_blank>"
					    	%>
<textarea style='font:10pt Arial' rows=29 cols=120 name="body">This letter is to inform you of changes in the heart allocation system. United Network for Organ Sharing (UNOS) has created new criteria for the Heart Waiting List that will go into effect on Thursday, October 18, 2018.

There are six new medical statuses: status 1, status 2, status 3, status 4, status 5, and status 6. Each status is based on medical urgency or current health status. Status 7 will still be used for inactive patients. These changes were made to reduce wait list deaths, to gain better understanding of a candidates risk without a transplant, and to take into account the use of mechanical support devices.

On October 18, 2018, you will be changed from status [status] to status [status]. You will continue to accrue wait time.  We have enclosed informational resources from UNOS which should help answer some of the questions you may have concerning the concerning the new heart allocation system. We will let you know of additional changes to your status on the wait list as they occur.

We would also like to let you know of another change to our program policy. The committee has decided the travel time to the University of Washington Medical Center when patients are called in for a transplant will be increased to 6 hours, instead of the 3 hours we had previously requested. This change will go into effect immediately.

Thank you,



Erin K. Wilson
Cardiac Transplant Service
Program Coordinator
UNOS Data Coordinator


Cc: Patient's chart</textarea>
							<br><input type=submit name=action value='Print Preview'></form></body></html>
						<%End If
						rs.Close
						Set rs = Nothing
						conn_max.Close
						Set conn_max = Nothing%>