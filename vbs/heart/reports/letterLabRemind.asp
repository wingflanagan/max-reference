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
					    	note = letterHead()
					    	note = note + letterBody()
					    	note = note + letterFooter()

							If action = "Print Preview" Then
					    		note = note + "<p style='page-break-before: always'><form action=letterLabRemind.asp?ID="+Request("ID")+" method=post>" & _
					    		"<input type=submit name=action value='Send to Orca'></form></p>"
								Response.Write note
							Else
						    	saveNote MRN,note,"TRANO^flex","Transplant Services",Date,0,0,0,0,"",""
								Response.Write "<p align=center><font color=purple><b>NOTE SENT TO ORCA!</b></font></p>"
							End If
						Else
						    LogAccess "heart",Request("ID")
					    	Response.Write letterHead()
					    	Response.Write letterBody()
					    	Response.Write letterFooter()
					    	Response.Write "<form action=letterLabRemind.asp?ID="+Request("ID")+" method=post target=_blank>"
					    	Response.Write "<input type=submit name=action value='Print Preview'></form>"
					    End If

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
					  	htm = htm + rs("LastName")&",<br><br>"
					  	letterHead = htm
					End Function

					Function letterBody()
					    htm = "This is a friendly reminder that you are due for transplant labs.<br><br>" & _
					    "Blood draw orders have been written. Please call the transplant office to let us know when and where you will be getting your labs drawn."
					  	letterBody = htm
					End Function

					Function letterFooter()
						htm = "<br><br>Thanks<br>Cardiac Transplant Team<br>206-598-8181</body></html>"
					  	letterFooter = htm
					End Function

					rs.Close
					Set rs = Nothing
					conn_max.Close
					Set conn_max = Nothing
%>