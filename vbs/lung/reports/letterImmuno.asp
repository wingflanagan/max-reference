<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<%
						Dim conn_max,conn_mind
						Dim rs,rs0,rs1,rs2,rs3,rs4,rs5,rs6
						Dim chg,MRN,htm,note,col3,cnt,npi1,npi2,npi3,npi4,action
						chg = Request("chg")
					    action = Request.Form("action")
					    Set conn_mind = Server.CreateObject("ADODB.Connection")
						Set conn_max = Server.CreateObject("ADODB.connection")
						conn_max.open Session("conn_max")

						Set rs = conn_max.Execute("SELECT * FROM PatientDemographic WHERE PatientID = " & Request("ID"))
						MRN = "U"+Replace(rs("HospitalNum"),"-","")

						Set rs1 = conn_max.Execute("SELECT b.* FROM Providers a,Physicians b" & _
						" WHERE a.PatientID = " & Request("ID") & _
						" AND a.Inactive = 0" & _
						" AND a.Referring = 0" & _
						" AND a.PhysicianID = b.PhysicianID" & _
						" ORDER BY isnull(a.Attending,0) desc")

					    Set rs2 = conn_max.Execute("SELECT * FROM ImmunoReview WHERE ReviewID = " & Request("Review"))
						If rs2("Origin") = "HMC" Then
						  conn_mind.Open Session("conn_mindh")
						Else
						  conn_mind.Open Session("conn_mind")
						End If

					    Set rs5 = conn_max.Execute("SELECT * FROM Immunosup" & _
					    " WHERE PatientID = " & Request("ID") & _
					    " AND StartDate <= '" & Date & "'" & _
					    " AND (StopDate > '" & Date & "' OR StopDate is null)" & _
					    " ORDER BY StartDate")

					    Set rs6 = conn_max.Execute("SELECT UserName FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

						If Len(action) > 0 Then
							note = ""
							If action = "Print Preview" Then
					    		note = "<form action=letterImmuno.asp?chg="+chg+"&ID="+Request("ID")+"&Review="+Request("Review")+" method=post>" & _
					    		"<font color=red><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font> <input type=submit name=action value=SEND><br><br>"
							End If
					    	note = note + letterHead()
					    	note = note + letterBody()
					    	note = note + letterFooter()

							If action = "Print Preview" Then
								Response.Write note
							Else
					    		cnt = 0
								npi1 = 0
								npi2 = 0
								npi3 = 0
								npi4 = 0
								rs1.requery
								Do While Not rs1.EOF
									cnt = cnt + 1
									If cnt = 1 Then
										npi1 = rs1("npi")
									ElseIf cnt = 2 Then
										npi2 = rs1("npi")
									ElseIf cnt = 3 Then
										npi3 = rs1("npi")
									ElseIf cnt = 4 Then
										npi4 = rs1("npi")
									End If
									rs1.MoveNext
								Loop
						    	saveNote MRN,note,"TRANO^flex","Transplant Services",Date,npi1,npi2,npi3,npi4,"32892",""

						    	conn_max.Execute("UPDATE ImmunoReview SET" & _
						    	" PatientID = " & Request("ID") & "," & _
						    	" DatePtNotified = '" & newstr(rs2("DatePtNotified")) & " Patient notified by letter on " & Date() & "'," & _
						    	" PtNotifiedBy = '" & newstr(rs6("UserName")) & " " & Now() & "'" & _
						    	" WHERE ReviewID = " & Request.QueryString("Review"))

								Response.Write "<p align=center><font color=purple><b>NOTE SENT TO ORCA/MIND!</b></font></p>"
							End If
						Else
						    LogAccess "lung",Request("ID")
					    	Response.Write "<form action=letterImmuno.asp?chg="+chg+"&ID="+Request("ID")+"&Review="+Request("Review")+" method=post>"
					    	Response.Write "<input type=submit name=action value='Print Preview'><br><br>"
					    	Response.Write letterHead()
					    	Response.Write letterBody()
					    	Response.Write letterFooter()
					    End If

					Function letterHead()
					  	htm = "<html><head><title>MAX Letter</title></head><body bgcolor=white style='font:10pt Arial'><center>"

					  	If action = "SEND" Then
					    	htm = htm + "<b>UW Medicine Lung Transplant Program</b><br>"
					  	Else
					    	htm = htm + "<img src=/vbs/images/uwmed-logo.gif><br><br>"
					  	End If
					  	htm = htm + "1959 NE Pacific Street, Box 356171<br>"
					  	htm = htm + "Seattle, Washington 98195-6171<br>"
					  	htm = htm + "Phone 206-598-5668 Fax 206-598-3856<br><br></center>"
					  	htm = htm + CStr(Date) &"<br><br><br>"
					  	htm = htm + rs("FirstName")&" "& rs("LastName")&"<br>"
					  	htm = htm + rs("Address")&" "&rs("Address2")&"<br>"
					  	htm = htm + rs("City")&", "&rs("State")&"  "&rs("Zip")&" "&rs("Zipext")&"<br><br>"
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
					    htm = rs2("MDReview")&" has reviewed your lab work drawn "&FormatDateTime(rs2("LabDate"),2)&":<br><br>"
					    htm = htm + "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'><tr><td align=center><b>Test</td><td align=center><b>Result</td>"

						Set rs4 = conn_max.Execute("SELECT * FROM LabValues l,LungLabCode c" & _
					    " WHERE l.PatientID = " & Request("ID") & _
					    " AND l.LabDate between dateadd(hour,-12,'"&rs2("LabDate")&"') and '"&rs2("LabDate")&"'"  & _
					    " AND l.LabNum = c.LabNum")
                        If rs4.EOF Then
                          	htm = htm + "<td align=center><b>Normal</td></tr>"
                          	col3 = 1
                        Else
                          	htm = htm + "</tr>"
                        End If
					    rs4.Close
					    Set rs4 = Nothing

						getLabs("Chemistry")
						getLabs("Hematology")
						getLabs("Coagulation")
						getLabs("Liver Function")
						getLabs("Other Labs")
						getLabs("Immunosuppression")
						htm = htm + "</table><br>"

					    If Len(action) = 0 Then
					    	htm = htm + "<textarea rows=20 cols=80 name=eBody>Based on your most recent blood levels, "

							If chg = 1 Then
						  	    htm = htm + "change in immunosuppression medication dosage is recommended. "
							Else
						  	    htm = htm + "no changes in immunosuppression medication dosages are recommended at this time. "
							End If
							htm = htm + "According to our transplant medication records, your current immunosuppression medications are:" & vbcrlf

							Do While Not rs5.EOF
						    	if rs5("Immuno")="Tac" then
						    		htm = htm + vbcrlf & "Tacrolimus at "&rs5("Dose")&" "&rs5("Frequency")
						    	else
						    		htm = htm + vbcrlf & rs5("Immuno")&" at "&rs5("Dose")&" "&rs5("Frequency")
						    	End If
						    	rs5.MoveNext
							Loop
					    	If chg = 1 Then
					    		htm = htm + vbcrlf + vbcrlf & rs2("MDReview")&" on "&rs2("ReviewDate")&" ordered the following change to immunosuppression dose:" & vbcrlf
					            If Len(rs2("SirolOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "Sirolimus change to " & rs2("SirolOrder")
						        End If
						        If Len(rs2("CSAOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "CSA change to " & rs2("CSAOrder")
						        End If
						        If Len(rs2("TacroOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "Tacrolimus change to " & rs2("TacroOrder")
						        End If
						        If Len(rs2("MMFOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "MMF change to " & rs2("MMFOrder")
						        End If
						        If Len(rs2("AntibodyOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "Antibody change to " & rs2("AntibodyOrder")
						        End If
						        If Len(rs2("SteroidOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "Steroid change to " & rs2("SteroidOrder")
						        End If
						        If Len(rs2("CytokineInhibitorOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "Cytokine Inhibitor change to " & rs2("CytokineInhibitorOrder")
						        End If
						        If Len(rs2("EverolOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "Everolimus change to " & rs2("EverolOrder")
						        End If
                                If Len(rs2("OtherOrder"))> 0 Then
                            	    htm = htm + vbcrlf & "Other change to " & rs2("OtherOrder")
						        End If
						    End If
							htm = htm + vbcrlf & vbcrlf & "If an above dose is not correct, please contact your transplant coordinator or call the Lung Transplant office at 206-598-5668."
							htm = htm + "</textarea><br>"
						Else
							htm = htm + Replace(Replace(Request("eBody"),vbcrlf,"<br>"),Chr(34),"'")
							htm = htm + "<input type=hidden name=eBody value=" & Chr(34) & Replace(Request("eBody"),Chr(34),"'") & Chr(34) & "></input>"
						End If
					  	letterBody = htm
					End Function

					Sub getLabs(labCat)
					  Set rs0 = conn_max.Execute("SELECT LabType,LabNum,mcode" & _
					  " FROM LungLabCode" & _
					  " WHERE LabCat = '" & labCat & "'" & _
					  " AND LabNum > 0" & _
					  " ORDER BY LabCatSeq")
					  Do While Not rs0.EOF
					    Set rs3 = conn_mind.Execute("SELECT LabType=m.mcode_label,LabValue=r.result,RefRange=r.ref_range,LabValueTxt=trim(isnull(t.lab_result_txt,''))" & _
					    " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
					    " LEFT JOIN lab_result_txt t" & _
					    " ON r.pat_no = t.pat_no" & _
            			" AND r.lab_result_seq = t.lab_result_seq" & _
           				" AND t.lab_result_txt_order = 0" & _
            			" AND t.note_no = 0," & _
            			" mcode m" & _
            			" WHERE i1.id = '" & MRN & "'" & _
            			" AND i1.ent_id = i2.ent_id" & _
            			" AND i2.id = b.pat_no" & _
						" AND b.collect_dttm between dateadd(hh,-12,'"&rs2("LabDate")&"') and '"&rs2("LabDate")&"'"  & _
            			" AND b.result_status not in ('P','X')" & _
            			" AND b.pat_no = r.pat_no" & _
            			" AND b.lab_batt_seq = r.lab_batt_seq" & _
            			" AND r.test_mcode_seq = m.mcode_seq" & _
            			" AND m.mcode in ('" & Replace(rs0("mcode"),",","','") & "')" & _
            			" ORDER BY b.collect_dttm desc")
                        Do While Not rs3.EOF
							If Len(rs3("LabValue"))>0 then
								htm = htm + "<td align=center nowrap>"&rs3("LabType")&"</td><td align=center>"&Round(rs3("LabValue"),2)&"</td>"
							ElseIf Len(rs3("LabValueTxt"))>0 then
								htm = htm + "<td align=center nowrap>"&rs3("LabType")&"</td><td align=center>"&rs3("LabValueTxt")&"</td>"
							End If
							If col3 = 1 Then
							  	If Len(rs3("RefRange"))>0 then
									htm = htm + "<td align=center nowrap>"&rs3("RefRange")
							  	Else
									htm = htm + "<td>"
							  	End If
							End If
							htm = htm + "</td></tr>"
							rs3.MoveNext
						Loop
					    rs3.Close
					    Set rs3 = Nothing

						Set rs4 = conn_max.Execute("SELECT LabValue" & _
					    " FROM LabValues" & _
					    " WHERE PatientID = " & Request("ID") & _
					    " AND LabDate between dateadd(hour,-12,'"&rs2("LabDate")&"') and '"&rs2("LabDate")&"'"  & _
					    " AND LabNum = " & rs0("LabNum") & _
					    " ORDER BY LabDate desc")
						Do While not rs4.EOF
							htm = htm + "<tr><td align=center nowrap>"&rs0("LabType")&"</td><td align=center>"&rs4("LabValue")&"</td></tr>"
							rs4.MoveNext
						Loop
					    rs4.Close
					    Set rs4 = Nothing
					    rs0.MoveNext
					  Loop
					  rs0.Close
					  Set rs0 = Nothing
					End Sub

					Function letterFooter()
						htm = "<br><br>Sincerely,<br><br><br>"&rs2("MDReview")&"<br>UW Medicine Lung Transplant Program<br><br>"
						htm = htm + "CCs:<br>UW Medicine Medical Records ("+MRN+")<br><br>Pharm, Medications<br>"
						Do While Not rs1.EOF
							htm = htm + "<br>"&rs1("FName")&" "&rs1("LName")&", "&rs1("Prefixe")
							If Len(rs1("Address1")) > 0 Then htm = htm + "<br>"&rs1("Address1")
							If Len(rs1("Address2")) > 0 Then htm = htm + "<br>"&rs1("Address2")
							htm = htm + "<br>"&rs1("City")&", "&rs1("State")&"  "&rs1("Zip")&"<br>"
							rs1.MoveNext
						Loop
						htm = htm + "</body></html></form>"
					  	letterFooter = htm
					End Function

                    Function newstr(str)
						If Len(str) > 0 Then newstr = Replace(Replace(str,"'","''"),Chr(34),"&quot;")
					End Function

					rs.Close
					Set rs = Nothing
					rs1.Close
					Set rs1 = Nothing
					rs2.Close
					Set rs2 = Nothing
					rs5.Close
					Set rs5 = Nothing
					rs6.Close
					Set rs6 = Nothing
				    conn_mind.Close
	                Set conn_mind = Nothing
					conn_max.Close
					Set conn_max = Nothing
					%>