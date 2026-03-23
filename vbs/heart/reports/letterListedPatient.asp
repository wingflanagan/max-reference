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
					    		note = note & "<p style='page-break-before:always'><form action=letterListedPatient.asp?WaitID="+Request("WaitID")+" method=post>" & _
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
					    	Response.Write "<form action=letterListedPatient.asp?WaitID="+Request("WaitID")+" method=post target=_blank>"
					    	%>
<textarea style='font:10pt Arial' rows=43 cols=120 name="body">On behalf of the University of Washington Cardiac Transplant Program, it is my pleasure to inform you that you have been approved as a candidate for cardiac transplant. You were officially registered on the United Network for Organ Sharing (UNOS) Patient Waiting List as a <%=rs("UNOSStatus")%> candidate on <%=FormatDateTime(rs("StartDate"),1)%>. You are considered a <%=rs("UNOSStatus")%> candidate because [status justification]. If your status changes, we will let you know.

We cannot guarantee how long the waiting period for an organ will be. This can make the wait an emotionally stressful time. We encourage you to try to carry on with your life as normally as possible. Some patients find it helpful to participate in the Heart Transplant Support Group, which takes place the second Thursday of each month at the University of Washington Medical Center. When you are able, please consider attending this meeting. There is also a support group for caregivers on the fourth Thursday of each month. The cardiac transplant social worker, Miko Mergens, can also provide resources and information to help you through the waiting period. Additionally, you should continue to attend any regularly scheduled appointments.

Please notify the Cardiac Transplant office if any of the following information changes:

* Your telephone number (either home or mobile) changes
* Your mailing and/or home address changes
* Your medications change
* Your insurance changes
* You become ill or require hospitalization
* You receive a blood transfusion
* You are planning to travel, especially if you are going out of the area

If you wish to seek listing at another center offering transplant services, please be aware that you are free to do so. This will not affect your listing with the University of Washington Medical Center, nor will it affect the waiting time you have already accrued with our center. You may speak to any of your providers about referrals to alternate transplant centers if you choose. An informational insert from UNOS is included with this letter about multiple listing. There is also a brief notice from UNOS about the resources and services that they provide to transplant candidates, recipients and families. If you have access to the internet, you can also find information about the transplant process at the UNOS website (www.unos.org).

Please feel free to contact any of the Cardiac Transplant team members at 206-598-8181 if you have any questions or we can assist you in any way.

Thank you,



Erin K. Wilson
Program Coordinator
Cardiac Transplant Service</textarea>
							<br><input type=submit name=action value='Print Preview'></form></body></html>
						<%End If
						rs.Close
						Set rs = Nothing
						conn_max.Close
						Set conn_max = Nothing%>