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
						Set rs = conn_max.Execute("SELECT wl.StartDate,wl.UNOSStatus,d.PatientID,MRN='U'+Replace(d.HospitalNum,'-',''),d.LastName,d.FirstName,d.Gender,d.Address,d.Address2,d.City,d.State,d.Zip" & _
						" FROM HeartWaitList wl,WorkupHeart w,PatientDemographic d" & _
						" WHERE wl.WaitListID = " & Request("WaitID") & _
						" AND wl.ReferralID = w.ReferralID" & _
						" AND w.PatientID = d.PatientID")
						If Len(action) > 0 Then
					    	note = letterHead()
					    	note = note + Replace(Request("body"),vbCrLf,"<BR>")
							If action = "Print Preview" Then
					    		note = note & "<p style='page-break-before:always'><form action=letterStatus7Patient.asp?WaitID="+Request("WaitID")+" method=post>" & _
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
					    	Response.Write "<form action=letterStatus7Patient.asp?WaitID="+Request("WaitID")+" method=post target=_blank>"
					    	%>
<textarea style='font:10pt Arial' rows=20 cols=120 name="body">This letter is to inform you of a change in your status as a cardiac transplant candidate on the United Network for Organ Sharing (UNOS) Waiting List that was made on <%=FormatDateTime(rs("StartDate"),1)%>. In light of your [reason], you have been changed to status 7 for the time being. This does not mean that you have been removed from the waiting list, but rather that you are not currently being matched for organs.

We are notifying you of this status change in writing according to UNOS and University of Washington policies. We will let you know of additional changes to your status on the wait list as they occur.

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