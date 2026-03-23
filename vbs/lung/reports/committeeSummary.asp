<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
					Dim rs,rs1,conn_max,MRN,htm,html,pp0,pp1,pp2,pp3,dx,organType,organ,ost,study,pSection,cnt,meetsAll,firstChk,DietAttended,SWAttended,NoDietSWStmt,otherMD
					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")
					Set rs = conn_max.Execute("EXEC qLungCommittee @IDConf = " & Request("Conf"))
					If Not rs.EOF Then
					  MRN = "U"&Replace(rs("HospitalNum"),"-","")
					  If rs("OrganSubType") = "Heart-Lung" Then
						organType = "a combined heart-lung"
						organ = "heart/lung"
						ost = "hl-"
					  ElseIf rs("OrganSubType") = "All" Then
						organType = "either a single or bilateral"
						organ = "lung"
					  Else
						organType = "a " & LCase(Replace(rs("OrganSubType"),"-","/"))
						organ = "lung"
					  End If
					  If Request("Action") = "Send" Then
					    saveNote MRN,Request("note"),"TRANO^flex","Transplant Services",Date,"","","","","",""
					    Response.Write "<p><font size=+1 color=purple>Sent to ORCA</font></p>"
					    Response.Write Request("note")
					    Response.End
					  ElseIf Request("Action") = "Print" Then
					    htm = "<html><body bgcolor=white style='font:10pt Arial'>" & Request("hdr")

						If rs("Decision") = "Denied" Then
						    htm = htm & "<br><br>"&Replace(Request("txtBody1"),vbCrlf,"<br>")&"<br>"
						    htm = htm & getInd&"<br>"
							html = getInCrit
						    If Len(html) > 0 Then htm = htm & "<br>"&Replace(Request("txtBody2"),vbCrlf,"<br>")&"<br>"&html
							html = getAbsCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody3"),vbCrlf,"<br>")&"<br>"&html
							html = getRelCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody4"),vbCrlf,"<br>")&"<br>"&html
						    htm = htm & "<br><br>"&Replace(Request("txtBody5"),vbCrlf,"<br>")
							html = getStudies("Pending")
						    If Len(html) > 0 Then htm = htm & "<br>"&html
							html = getStudies("Before Listing")
						    If Len(html) > 0 Then htm = htm & "<br>"&html
							html = getStudies("Recommendations")
						    If Len(html) > 0 Then htm = htm & "<br>"&html
						    htm = htm & "<br><br>"&txtStr(Request("txtBody6"))

						ElseIf rs("Decision") = "Remove from Transplant List" Then
						    htm = htm & "<br><br>"&Replace(Request("txtBody1"),vbCrlf,"<br>")&"<br>"
						    htm = htm & getInd&"<br>"
							html = getInCrit
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody2"),vbCrlf,"<br>")&"<br>"&html
							html = getAbsCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody3"),vbCrlf,"<br>")&"<br>"&html
							html = getRelCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody4"),vbCrlf,"<br>")&"<br>"&html
						    htm = htm & "<br><br>"&Replace(Request("txtBody5"),vbCrlf,"<br>")
							html = getStudies("Pending")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyP"),vbCrlf,"<br>")&"<br>"&html
							html = getStudies("Before Listing")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyB"),vbCrlf,"<br>")&"<br><br>"&html
							html = getStudies("Recommendations")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyR"),vbCrlf,"<br>")&"<br><br>"&html

						ElseIf rs("Decision") = "Remove from Transplant List (too well)" Then
						    htm = htm & "<br><br>"&Replace(Request("txtBody1"),vbCrlf,"<br>")&"<br>"
						    htm = htm & getInd&"<br>"
							html = getInCrit
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody2"),vbCrlf,"<br>")&"<br>"&html
							html = getAbsCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody3"),vbCrlf,"<br>")&"<br>"&html
							html = getRelCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody4"),vbCrlf,"<br>")&"<br>"&html
						    htm = htm & "<br><br>"&Replace(Request("txtBody5"),vbCrlf,"<br>")
							html = getStudies("Pending")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyP"),vbCrlf,"<br>")&"<br>"&html
							html = getStudies("Before Listing")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyB"),vbCrlf,"<br>")&"<br><br>"&html
							html = getStudies("Recommendations")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyR"),vbCrlf,"<br>")&"<br><br>"&html

						ElseIf rs("Decision") = "Deferred - Evaluation Incomplete/Further Testing Necessary" Then
						    htm = htm & "<br><br>"&Replace(Request("txtBody1"),vbCrlf,"<br>")&"<br>"
						    htm = htm & getInd&"<br>"
							html = getInCrit
						    If Len(html) > 0 Then htm = htm & "<br>"&Replace(Request("txtBody2"),vbCrlf,"<br>")&"<br>"&html
							html = getAbsCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody3"),vbCrlf,"<br>")&"<br>"&html
							html = getRelCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody4"),vbCrlf,"<br>")&"<br>"&html
							html = getStudies("Pending")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyP"),vbCrlf,"<br>")&"<br>"&html
							html = getStudies("Before Listing")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyB"),vbCrlf,"<br>")&"<br><br>"&html
							html = getStudies("Recommendations")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyR"),vbCrlf,"<br>")&"<br><br>"&html

						ElseIf rs("Decision") = "Deferred - Too Well" Then
						    htm = htm & "<br><br>"&Replace(Request("txtBody1"),vbCrlf,"<br>")&"<br>"
						    htm = htm & getInd&"<br>"
							html = getInCrit
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody2"),vbCrlf,"<br>")&"<br>"&html
							html = getAbsCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody3"),vbCrlf,"<br>")&"<br>"&html
							html = getRelCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody4"),vbCrlf,"<br>")&"<br>"&html
						    htm = htm & "<br><br>"&Replace(Request("txtBody5"),vbCrlf,"<br>")
							html = getStudies("Pending")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyP"),vbCrlf,"<br>")&"<br>"&html
							html = getStudies("Before Listing")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyB"),vbCrlf,"<br>")&"<br><br>"&html
							html = getStudies("Recommendations")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyR"),vbCrlf,"<br>")&"<br><br>"&html

						ElseIf rs("Decision") = "Approved Pending" Then
						    htm = htm & "<br><br>"&Replace(Request("txtBody1"),vbCrlf,"<br>")&"<br>"
						    htm = htm & getInd
							html = getInCrit
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody2"),vbCrlf,"<br>")&"<br>"&html
							html = getAbsCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody3"),vbCrlf,"<br>")&"<br>"&html
							html = getRelCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody4"),vbCrlf,"<br>")&"<br>"&html
						    htm = htm & "<br><br>"&Replace(Request("txtBody5"),vbCrlf,"<br>")
							html = getStudies("Pending")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyP"),vbCrlf,"<br>")&"<br>"&html
							html = getStudies("Before Listing")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyB"),vbCrlf,"<br>")&"<br><br>"&html
							html = getStudies("Recommendations")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyR"),vbCrlf,"<br>")&"<br><br>"&html

						ElseIf rs("Decision") = "Status 7" Then
						    htm = htm & "<br><br>"&Replace(Request("txtBody1"),vbCrlf,"<br>")&"<br>"
						    htm = htm & getInd&"<br>"
							html = getInCrit
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody2"),vbCrlf,"<br>")&"<br>"&html
							html = getAbsCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody3"),vbCrlf,"<br>")&"<br>"&html
							html = getRelCon
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBody4"),vbCrlf,"<br>")&"<br>"&html
						    htm = htm & "<br><br>"&Replace(Request("txtBody5"),vbCrlf,"<br>")
							html = getStudies("Pending")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyP"),vbCrlf,"<br>")&"<br>"&html
							html = getStudies("Before Listing")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyB"),vbCrlf,"<br>")&"<br><br>"&html
							html = getStudies("Recommendations")
						    If Len(html) > 0 Then htm = htm & "<br><br>"&Replace(Request("txtBodyR"),vbCrlf,"<br>")&"<br><br>"&html
						End If
						htm = htm & "</body></html>"
						Response.Write htm
						%>
						<p style='page-break-before: always'>
						<form action="committeeSummary.asp?Referral=<%=Request("Referral")%>&ID=<%=Request("ID")%>&Conf=<%=Request("Conf")%>" method=post>
						<input type=hidden name=Action value=Send>
						<input type=hidden name=note value="<%=htm%>">
						<input type=submit name=btnSubmit value="Send to ORCA">
						</form></body></html>
					  <%Else%>
					    <html><body bgcolor=white style="font:10pt Arial">
						<form action="committeeSummary.asp?Referral=<%=Request("Referral")%>&ID=<%=Request("ID")%>&Conf=<%=Request("Conf")%>" method=post name=frmDisplay >
						<input type="hidden" name="Action" value="Print">
						<%
						If rs("Gender") = "F" Then
							pp0 = "her"
							pp1 = "she"
							pp2 = "her"
							pp3 = "Ms."
						Else
							pp0 = "him"
							pp1 = "he"
							pp2 = "his"
							pp3 = "Mr."
						End If
						Set rs1 = conn_max.Execute("SELECT * FROM PreTxLungClinical WHERE ReferralID = " & Request("Referral"))
						If Not rs1.EOF Then dx = getDx(rs1("PrimDx"),rs1("PrimDxSpecify"),rs1("iipAIP"),rs1("iipBOOP"),rs1("iipDIP"),rs1("iipIPF"),rs1("iipNIP"),rs1("iipLIP"),rs1("iipRB"))
						rs1.Close
						Set rs1 = Nothing
						htm = "<b>Selection Committee Summary"&_
						"<p/>"&rs("FirstName")&" "&rs("LastName")&"&nbsp;&nbsp;"&MRN&_
						"<br>Diagnosis:</b> "&dx&_
						"<p/><b>Date:</b> "&rs("Committee")&_
						"<br><b>Attendees:</b>"
						Set rs1 = conn_max.Execute("SELECT * FROM LungEmployees" & _
						" WHERE EmployeeID in ("&isNull(rs("MD1ID"))&","&isNull(rs("MD2ID"))&","&isNull(rs("MD3ID"))&","&isNull(rs("MD4ID"))&","&_
						isNull(rs("MD5ID"))&","&isNull(rs("MD6ID"))&","&isNull(rs("MD7ID"))&","&isNull(rs("MD8ID"))&","&_
						isNull(rs("MD9ID"))&","&isNull(rs("MD10ID"))&","&isNull(rs("MD11ID"))&","&isNull(rs("MD12ID"))&")"&_
						" ORDER BY EmployLName,EmployFName")
						Do While Not rs1.EOF
							htm = htm & "<br>"&rs1("EmployFName")&" "&rs1("EmployLName")
							If Len(rs1("Prefixe")) > 0 Then htm = htm & ", "&rs1("Prefixe")
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						If Len(rs("OtherMD")) > 0 Then
							otherMD = Replace(rs("OtherMD"),vbcrlf,"<br>")
							otherMD = Replace(otherMD,"<br><br><br>","<br>")
							otherMD = Replace(otherMD,"<br><br>","<br>")
							If Right(otherMD,4) = "<br>" Then otherMD = Mid(otherMD,1,Len(otherMD)-4)
							htm = htm & "<br>"&otherMD
						End If
						Set rs1 = conn_max.Execute("SELECT * FROM LungEmployees" & _
						" WHERE EmployeeID in ("&isNull(rs("PH1ID"))&","&isNull(rs("PH2ID"))&","&isNull(rs("PH3ID"))&","&isNull(rs("PH4ID"))&","&isNull(rs("SW1ID"))&","&isNull(rs("SW2ID"))&","&isNull(rs("SW3ID"))&","&isNull(rs("SW4ID"))&","&_
						isNull(rs("Diet1ID"))&","&isNull(rs("Diet2ID"))&","&isNull(rs("Diet3ID"))&","&isNull(rs("Diet4ID"))&","&isNull(rs("TxCoord1ID"))&","&isNull(rs("TxCoord2ID"))&","&isNull(rs("TxCoord3ID"))&","&isNull(rs("TxCoord4ID"))&","&isNull(rs("TxCoord5ID"))&","&isNull(rs("TxCoord6ID"))&","&_
						isNull(rs("Fin1ID"))&","&isNull(rs("Fin2ID"))&","&isNull(rs("Fin3ID"))&","&isNull(rs("Fin4ID"))&","&isNull(rs("Pss1ID"))&","&isNull(rs("Pss2ID"))&","&isNull(rs("Pss3ID"))&","&isNull(rs("Pss4ID"))&")"&_
						" ORDER BY EmployLName,EmployFName")
						Do While Not rs1.EOF
							htm = htm & "<br>"&rs1("EmployFName")&" "&rs1("EmployLName")
							If Len(rs1("Prefixe")) > 0 Then htm = htm & ", "&rs1("Prefixe")
							If rs1("Job") = "SW" Then SWAttended = True
							If rs1("Job") = "Dietitian" Then DietAttended = True
							rs1.MoveNext
						Loop
						rs1.Close
						Set rs1 = Nothing
						If Len(rs("OtherPH")) > 0 Then htm = htm & "<br>"&Replace(rs("OtherPH"),vbcrlf,"<br>")
						If Len(rs("OtherSW")) > 0 Then htm = htm & "<br>"&Replace(rs("OtherSW"),vbcrlf,"<br>")
						If Len(rs("OtherDiet")) > 0 Then htm = htm & "<br>"&Replace(rs("OtherDiet"),vbcrlf,"<br>")
						If Len(rs("OtherTx")) > 0 Then htm = htm & "<br>"&Replace(rs("OtherTx"),vbcrlf,"<br>")
						If Len(rs("OtherFin")) > 0 Then htm = htm & "<br>"&Replace(rs("OtherFin"),vbcrlf,"<br>")
						If Len(rs("OtherPSS")) > 0 Then htm = htm & "<br>"&Replace(rs("OtherPSS"),vbcrlf,"<br>")
						Response.Write htm%>
						<input type=hidden name=hdr value="<%=htm%>">
						<%
					If Not SWAttended Or Not DietAttended Then
						If Not SWAttended And Not DietAttended Then
							NoDietSWStmt = "Social work and nutrition"
						ElseIf Not SWAttended Then
							NoDietSWStmt = "Social work"
						ElseIf Not DietAttended Then
							NoDietSWStmt = "Nutrition"
						End If
						NoDietSWStmt = NoDietSWStmt & " notes and recommendations were reviewed, discussed and incorporated into the committee decision.  "
					End If
					If rs("Decision") = "Denied" Then%>
						<br><br><textarea style='font:10pt Arial' rows=7 cols=120 name="txtBody1">This summary reflects the unanimous decision of all members of the UW Medicine Lung Transplant Recipient Selection Committee, based on utilization of the UW Medicine Lung Transplant Recipient Selection Criteria.  <%=NoDietSWStmt%>

Patient is not accepted for placement on the waiting list at this time, as <%=pp1%> does not meet the selection criteria for <%=organ%> transplantation at UWMC.

Patient meets the following indications for <%=organ%> transplant:</textarea>
						<br><%=getInd%><br>
						<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody2">Patient meets Selection Criteria set forth by the UW Medicine Lung Transplant Selection Committee for placement on the waiting list for a bilateral transplant including:</textarea>
						<br><%=getInCrit%>
						<%htm = getAbsCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBody3"><%=getAbsConInt%></textarea>
							<br><%=htm%>
						<%End If
						htm = getRelCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBody4"><%=getRelConInt%></textarea>
							<br><%=htm%>
						<%End If%>
						<br><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtBody5">This combination of factors creates a high risk for serious complications after <%=organ%> transplant and reduces the likelihood of a good outcome from a <%=organ%> transplant.  Therefore, <%=pp3%>&nbsp;<%=rs("LastName")%> is not a candidate for <%=organ%> transplant at UWMC; however, <%=pp1%> may seek evaluation for transplant at other centers.</textarea>
						<%htm = getStudies("Pending")
						If Len(htm) > 0 Then%>
							<br><%=htm%>
						<%End If
						htm = getStudies("Before Listing")
						If Len(htm) > 0 Then%>
							<br><%=htm%>
						<%End If
						htm = getStudies("Recommendations")
						If Len(htm) > 0 Then%>
							<br><%=htm%>
						<%End If%>
						<br><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtBody6"></textarea>

					<%ElseIf rs("Decision") = "Remove from Transplant List" Then%>
						<br><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtBody1">This summary reflects the unanimous decision of all members of the UW Medicine Lung Transplant Recipient Selection Committee, based on utilization of the UW Medicine Lung Transplant Recipient Selection Criteria.  <%=NoDietSWStmt%>

Patient meets the following indications for <%=organ%> transplant:</textarea>
						<br><%=getInd%><br>
						<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody2">The committee has determined that the patient will be removed from the waiting list as <%=pp1%> does not meet the selection criteria selected below.</textarea>
						<br><%=getInCrit%>
						<%htm = getAbsCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody3"><%=getAbsConInt%></textarea>
							<br><%=htm%>
						<%End If
						htm = getRelCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody4"><%=getRelConInt%></textarea>
							<br><%=htm%>
						<%End If%>
						<br><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtBody5">This combination of factors creates a high risk for serious complications after <%=organ%> transplant and reduces the likelihood of a good outcome from a <%=organ%> transplant.  Therefore, <%=pp3%>&nbsp;<%=rs("LastName")%> is not a candidate for <%=organ%> transplant at UWMC; however, <%=pp1%> may seek evaluation for transplant at other centers.</textarea><br>
						<%htm = getStudies("Pending")
						If Len(htm) > 0 Then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBodyP">Patient is accepted for placement on the waiting list for <%=organType%> transplant pending review of the following:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Before Listing")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyB">The following will need to be completed prior to placement on the waiting list:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Recommendations")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyR">The following are recommended while awaiting transplant:</textarea><br>
							<br><%=htm%>
						<%End If

					ElseIf rs("Decision") = "Remove from Transplant List (too well)" Then%>
						<br><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtBody1">This summary reflects the unanimous decision of all members of the UW Medicine Lung Transplant Recipient Selection Committee, based on utilization of the UW Medicine Lung Transplant Recipient Selection Criteria.  <%=NoDietSWStmt%>

Patient meets the following indications for <%=organ%> transplant:</textarea>
						<br><%=getInd%><br>
						<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody2">The committee has determined that the patient will be removed from the waiting list as <%=pp1%> does not meet the selection criteria selected below.</textarea>
						<br><%=getInCrit%>
						<%htm = getAbsCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody3"><%=getAbsConInt%></textarea>
							<br><%=htm%>
						<%End If
						htm = getRelCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody4"><%=getRelConInt%></textarea>
							<br><%=htm%>
						<%End If%>
						<br><br><textarea style='font:10pt Arial' rows=3 cols=120 name="txtBody5">This combination of factors creates a high risk for serious complications after <%=organ%> transplant and reduces the likelihood of a good outcome from a <%=organ%> transplant.  Therefore, <%=pp3%>&nbsp;<%=rs("LastName")%> is not a candidate for <%=organ%> transplant at UWMC; however, <%=pp1%> may seek evaluation for transplant at other centers.</textarea><br>
						<%htm = getStudies("Pending")
						If Len(htm) > 0 Then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBodyP">Patient is accepted for placement on the waiting list for <%=organType%> transplant pending review of the following:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Before Listing")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyB">The following will need to be completed prior to placement on the waiting list:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Recommendations")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyR">The following are recommended while awaiting transplant:</textarea><br>
							<br><%=htm%>
						<%End If

					ElseIf rs("Decision") = "Deferred - Evaluation Incomplete/Further Testing Necessary" Then%>
						<br><br><textarea style='font:10pt Arial' rows=8 cols=120 name="txtBody1">This summary reflects the unanimous decision of all members of the UW Medicine Lung Transplant Recipient Selection Committee, based on utilization of the UW Medicine Lung Transplant Recipient Selection Criteria.  <%=NoDietSWStmt%>

Patient is not accepted for placement on the waiting list at this time, rather is deferred from listing, due to evaluation either being incomplete or the committee has identified further evaluation/testing to determine patient candidacy and timing of listing.

Patient meets the following indications for <%=organ%> transplant:</textarea>
						<br><%=getInd%><br>
						<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody2">Patient does meet selection criteria set forth by the UW Medicine Lung Transplant Selection Committee for <%=organType%> transplant including:</textarea>
						<br><%=getInCrit%>
						<%htm = getAbsCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody3"><%=getAbsConInt%></textarea>
							<br><%=htm%>
						<%End If
						htm = getRelCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody4"><%=getRelConInt%></textarea>
							<br><%=htm%>
						<%End If%>
						<%htm = getStudies("Pending")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtBodyP">The following studies, labs, appointments and/or actions will need to be completed as the next steps in assessing the patient's candidacy for <%=organ%> transplant.  Once the recommended diagnostic studies/tests and/or consultative appointments are completed to assess these relative contraindications, the patient's case will be re-presented for further recommendations regarding her placement on the waiting list.</textarea><br>
							<%=htm%>
						<%End If
						htm = getStudies("Before Listing")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyB">If approved for listing, the following will need to be completed prior to placement on the waiting list:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Recommendations")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBodyR">The following are also recommended for <%=pp3%>&nbsp;<%=rs("LastName")%> during this time of ongoing evaluation and preparation for possible future <%=organ%> transplantation.</textarea><br>
							<br><%=htm%>
						<%End If

					ElseIf rs("Decision") = "Deferred - Too Well" Then%>
						<br><br><textarea style='font:10pt Arial' rows=5 cols=120 name="txtBody1">The committee has determined that the patient does not currently meet the selection criteria in order to be actively listed at UW Medicine for <%=organ%> transplantation.  <%=NoDietSWStmt%>The patient does not demonstrate the need for transplant at this time due to the absence of the following indications for <%=organ%> transplant:

Patient meets the following indications for <%=organ%> transplant:</textarea>
						<br><%=getInd%><br>
						<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody2">Patient meets Selection Criteria set forth by the UW Medicine Lung Transplant Selection Committee for placement on the waiting list for <%=organType%> transplant including:</textarea>
						<br><%=getInCrit%>
						<%htm = getAbsCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody3"><%=getAbsConInt%></textarea>
							<br><%=htm%>
						<%End If
						htm = getRelCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody4"><%=getRelConInt%></textarea>
							<br><%=htm%>
						<%End If%>
						<br><br><textarea style='font:10pt Arial' rows=10 cols=120 name="txtBody5">As <%=pp3%>&nbsp;<%=rs("LastName")%>'s current level of function or diagnostic testing results are above the usual threshold for which <%=organ%> transplant is indicated, <%=pp2%> referral will be closed at this time.  We will be glad to review a future referral for <%=pp0%> should <%=pp1%> demonstrate changes consistent with the need for <%=organ%> transplantation such as a decline in lung function, an acceleration in <%=pp2%> trajectory of decline, increased frequency of exacerbations and/or functional impairment such that <%=organ%> transplant would be likely to provide benefit.

In the interim, we recommend that <%=pp1%> continue to have regular follow-up with your clinic, including serial testing such as pulmonary function tests and 6 minute walk studies in order to document the trajectory of his/her lung disease.

In addition, we also recommend the following for <%=pp3%>&nbsp;<%=rs("LastName")%> in preparation for possible future <%=organ%> transplantation.</textarea><br>
						<%htm = getStudies("Pending")
						If Len(htm) > 0 Then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBodyP">Patient is accepted for placement on the waiting list for <%=organType%> transplant pending review of the following:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Before Listing")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyB">The following will need to be completed prior to placement on the waiting list:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Recommendations")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyR">The following are recommended while awaiting transplant:</textarea><br>
							<br><%=htm%>
						<%End If

					ElseIf rs("Decision")="Approved Pending" Then%>
						<br><br><textarea style='font:10pt Arial' rows=6 cols=120 name="txtBody1">This summary reflects the unanimous decision of all members of the UW Medicine Lung Transplant Recipient Selection Committee, based on utilization of the UW Medicine Lung Transplant Recipient Selection Criteria.  <%=NoDietSWStmt%><%=pp3%>&nbsp;<%=rs("LastName")%> has been accepted for placement on the waiting list for <%=organType%> transplant pending completion and review of the plan outlined below.

Patient meets the following indications for <%=organ%> transplant:</textarea>
						<br><%=getInd%><br>
						<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody2">Patient meets Selection Criteria set forth by the UW Medicine Lung Transplant Selection Committee for placement on the waiting list for <%=organType%> transplant including:</textarea>
						<br><%=getInCrit%>
						<%htm = getAbsCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody3"><%=getAbsConInt%></textarea>
							<br><%=htm%>
						<%End If
						htm = getRelCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody4"><%=getRelConInt%></textarea>
							<br><%=htm%>
						<%End If%>
						<br><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtBody5">The following studies, labs, appointments and/or actions will be completed as the next steps in assessing the patient's candidacy for <%=organ%> transplant.  Once the recommended diagnostic studies/tests and/or consultative appointments are completed to assess these absolute and/or relative contraindications, the results/findings will be reviewed by an appropriate team member after which the patient may be placed on the waiting list.</textarea><br>
						<%htm = getStudies("Pending")
						If Len(htm) > 0 Then%>
							<br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyP">Patient is accepted for placement on the waiting list for <%=organType%> transplant pending review of the following:</textarea><br>
							<%=htm%>
						<%End If
						htm = getStudies("Before Listing")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyB">The following will need to be completed prior to placement on the waiting list:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Recommendations")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyR">The following are recommended while awaiting transplant:</textarea><br>
							<br><%=htm%>
						<%End If

					ElseIf rs("Decision") = "Status 7" Then%>
						<br><br><textarea style='font:10pt Arial' rows=8 cols=120 name="txtBody1">This summary reflects the unanimous decision of all members of the UW Medicine Lung Transplant Recipient Selection Committee, based on utilization of the UW Medicine Lung Transplant Recipient Selection Criteria.  <%=NoDietSWStmt%>

The committee recommends that patient be changed to Status 7 (temporarily inactive) on the waiting list due to not currently meeting the following selection criteria and/or due to the following absolute and/or relative contraindications as outlined below.

Patient meets the following indications for <%=organ%> transplant:</textarea>
						<br><%=getInd%><br>
						<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody2">Patient meets Selection Criteria set forth by the UW Medicine Lung Transplant Selection Committee for placement on the waiting list for <%=organType%> transplant including:</textarea>
						<br><%=getInCrit%>
						<%htm = getAbsCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody3"><%=getAbsConInt%></textarea>
							<br><%=htm%>
						<%End If
						htm = getRelCon
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBody4"><%=getRelConInt%></textarea>
							<br><%=htm%>
						<%End If%>
						<br><br><textarea style='font:10pt Arial' rows=4 cols=120 name="txtBody5">The following studies, labs, appointments and/or actions will need to be completed as the next steps in assessing the patient's candidacy for re-activation on the <%=organ%> transplant waiting list.  Once the recommended diagnostic studies/tests and/or consultative appointments are completed to assess these relative contraindications, the patient's case will be re-presented for further recommendations regarding his placement on the waiting list.</textarea><br>
						<%htm = getStudies("Pending")
						If Len(htm) > 0 Then%>
							<br><textarea style='font:10pt Arial' rows=2 cols=120 name="txtBodyP">Patient is accepted for placement on the waiting list for <%=organType%> transplant pending review of the following:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Before Listing")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyB">The following will need to be completed prior to placement on the waiting list:</textarea><br>
							<br><%=htm%>
						<%End If
						htm = getStudies("Recommendations")
						If Len(htm) > 0 Then%>
							<br><br><textarea style='font:10pt Arial' rows=1 cols=120 name="txtBodyR">The following are recommended while awaiting transplant:</textarea><br>
							<br><%=htm%>
						<%End If
					End If%>
					<p/><input type=submit name=btnSubmit value='Print Preview'></form>
				<%End If
				Response.Write "</body></html>"
			End If
			rs.Close
			Set rs = Nothing

			Function getInd()
				Dim ind
				Set rs1 = conn_max.Execute("SELECT a.codeDesc,b.Code,b.Comment" & _
				" FROM ddCode a LEFT JOIN LungConfInd b ON a.codeName = b.Code AND b.ConfID = " & Request("Conf") & _
				" WHERE a.codeType = '"&ost&"ind'" & _
				" ORDER BY a.codeName")
				Do While Not rs1.EOF
					If Len(rs1("Code")) > 0 Then
						ind = ind & "<br><u>X</u> " & rs1("codeDesc")
					Else
						ind = ind & "<br>_ " & rs1("codeDesc")
					End If
					If Len(rs1("Comment")) > 0 Then ind = ind & "<br>" & Replace(rs1("Comment"),vbcrlf,"<br>")
					rs1.MoveNext
				Loop
				rs1.Close
				Set rs1 = Nothing
				getInd = ind
			End Function

			Function getInCrit()
				Dim ic
				Set rs1 = conn_max.Execute("SELECT a.codeDesc,b.Code,b.Comment" & _
				" FROM ddCode a LEFT JOIN LungConfInCrit b ON a.codeName = b.Code AND b.ConfID = " & Request("Conf") & _
				" WHERE a.codeType = '"&ost&"gic'" & _
				" ORDER BY a.codeName")
				Do While Not rs1.EOF
					If Len(rs1("Code")) > 0 Then
						ic = ic & "<br><u>X</u> " & rs1("codeDesc")
					Else
						ic = ic & "<br>_ " & rs1("codeDesc")
					End If
					If Len(rs1("Comment")) > 0 Then ic = ic & "<br>" & Replace(rs1("Comment"),vbcrlf,"<br>")
					rs1.MoveNext
				Loop
				rs1.Close
				Set rs1 = Nothing
				getInCrit = ic
			End Function

			Function getStudies(section)
				Dim st
				Set rs1 = conn_max.Execute("SELECT Study,StudyOth,Comment" & _
				" FROM LungStudyCom" & _
				" WHERE PatientID = " & Request.QueryString("ID") & _
				" AND ConfID = " & Request.QueryString("Conf") & _
				" AND Section = '" & section & "'" & _
				" ORDER BY Study")
				Do While Not rs1.EOF
					If Mid(rs1("Study"),1,5) = "Other" Then
						st = st & "<li>"&rs1("StudyOth")
					Else
						st = st & "<li>"&rs1("Study")
					End If
					If Len(rs1("Comment")) > 0 Then st = st & ": " & Replace(rs1("Comment"),vbcrlf,"<br>")
					rs1.MoveNext
				Loop
				rs1.Close
				Set rs1 = Nothing
				getStudies = st
			End Function

			Function getAbsConInt()
				Set rs1 = conn_max.Execute("SELECT *" & _
				" FROM ddCode a,LungConfAbsCon b" & _
				" WHERE a.codeType = '"&ost&"cabs'" & _
				" AND a.codeDesc = 'None Identified'" & _
				" AND a.codeName = b.Code" & _
				" AND b.ConfID = " & Request("Conf"))
				If Not rs1.EOF Then
					getAbsConInt = "None of the following absolute contraindications were identified during the evaluation."
				Else
					If rs("Decision") = "Denied" Then
						getAbsConInt = "The following absolute contraindications were identified during the evaluation."
					Else
						getAbsConInt = "The following absolute contraindications were identified during the evaluation.  A plan for additional review, diagnostic studies and/or consultative appointments will be outlined below."
					End If
				End If
				rs1.Close
				Set rs1 = Nothing
			End Function

			Function getAbsCon()
				Dim ac
				Set rs1 = conn_max.Execute("SELECT a.codeDesc,b.Code,b.PlanDesc,b.Amenable" & _
				" FROM ddCode a LEFT JOIN LungConfAbsCon b ON a.codeName = b.Code AND b.ConfID = " & Request("Conf") & _
				" WHERE a.codeType = '"&ost&"cabs'" & _
				" AND a.codeDesc != 'None Identified'" & _
				" ORDER BY a.codeName")
				Do While Not rs1.EOF
					If Len(rs1("Code")) > 0 Then
						ac = ac & "<br><u>X</u> " & rs1("codeDesc") & "<br>"
						If rs1("Amenable") Then
							ac = ac & "The committee has identified this absolute contraindication for "&pp3&" "&rs("LastName")&".  After thorough review by the committee, the following plan has been outlined:<br>" & Replace(rs1("PlanDesc"),vbcrlf,"<br>")
						Else
							ac = ac & "The committee has identified this absolute contraindication for "&pp3&" "&rs("LastName")&".  After thorough review by the committee, this absolute contraindication is not amenable to further diagnostic testing, treatment and/or action on the part of the candidate."
						End If
					Else
						ac = ac & "<br>_ " & rs1("codeDesc")
					End If
					rs1.MoveNext
				Loop
				rs1.Close
				Set rs1 = Nothing
				getAbsCon = ac
			End Function

			Function getRelConInt()
				Set rs1 = conn_max.Execute("SELECT *" & _
				" FROM ddCode a,LungConfRelCon b" & _
				" WHERE a.codeType = '"&ost&"crel'" & _
				" AND a.codeDesc = 'None Identified'" & _
				" AND a.codeName = b.Code" & _
				" AND b.ConfID = " & Request("Conf"))
				If Not rs1.EOF Then
					getRelConInt = "None of the following relative contraindications were identified during the evaluation."
				Else
					If rs("Decision") = "Denied" Then
						getRelConInt = "The following relative contraindications were identified during the evaluation."
					Else
						getRelConInt = "The following relative contraindications were identified during the evaluation.  A plan for additional review, diagnostic studies and/or consultative appointments will be outlined below."
					End If
				End If
				rs1.Close
				Set rs1 = Nothing
			End Function

			Function getRelCon()
				Dim rc
				Set rs1 = conn_max.Execute("SELECT a.codeDesc,b.Code" & _
				" FROM ddCode a LEFT JOIN LungConfRelCon b ON a.codeName = b.Code AND b.ConfID = " & Request("Conf") & _
				" WHERE a.codeType = '"&ost&"crel'" & _
				" AND a.codeDesc != 'None Identified'" & _
				" ORDER BY a.codeName")
				Do While Not rs1.EOF
					If Len(rs1("Code")) > 0 Then
						rc = rc & "<br><u>X</u> " & rs1("codeDesc")
					Else
						rc = rc & "<br>_ " & rs1("codeDesc")
					End If
					rs1.MoveNext
				Loop
				rs1.Close
				Set rs1 = Nothing
				getRelCon = rc
			End Function

			Function isNull(val)
				If Len(val) > 0 Then
					isNull = val
				Else
					isNull = "null"
				End If
			End Function

			Function txtStr(val)
				txtStr = Replace(Replace(val,Chr(34),"''"),vbCrlf,"<br>")
			End Function

			conn_max.Close
			Set conn_max = Nothing
%>