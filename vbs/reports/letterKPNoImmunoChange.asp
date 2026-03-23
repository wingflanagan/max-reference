<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim oConn
					Dim objCmd1
					Dim strValues
					Dim note
					Dim objParm1
					Dim datedisplay
					Dim MRN
					Dim sql
					Dim strSQL
					Dim conn_mind
					Dim strSQL1
					Dim objRS1
					dim UserRS
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					'dim conn_tatyana
					dim objREmploy
						dim npi1
							npi1 = 0
							dim npi2
							npi2 = 0
							dim npi3
							npi3 = 0
							dim npi4
							npi4 = 0
					Dim patno,rs,rsm,labDt,labPanel
                    Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")



					'Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					'conn_tatyana.Open Session("conn_mind")
				

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

                    adCmdText = 1

                    Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
					%>

						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>

						</tr>
						</table>
						<br><hr>
						<p>
				<%
						note = "<html>"
						 Set objRS = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select * from PatientDemographic Where PatientID =" & Request.QueryString("ID") &" "
					objRS.Open strSQL, oConn,1 , 3

						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br>"&newstr(objRS("Address"))&" "&objRS("Address2")
						note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear "
						If objRS("Gender")="M" then
						note = note &"Mr. "&objRS("LastName")&","
						else
						note = note &"Ms. "&objRS("LastName")&","
						end if
					    note = note &"<br>"
					    Set objRS2 = Server.CreateObject("ADODB.Recordset")
					    objRS2.Open "Select * From ImmunoReview Where ReviewID="&Request.QueryString("Review")&"  " , oConn, 1, 3



						note = note &"<br>"&objRS2("MDReview")&" has reviewed your laboratory values dated "&objRS2("LabDate")&":"
						note = note &"<br>"

						'Set objRS3 = Server.CreateObject("ADODB.Recordset")
						'objRS3.open "SELECT label=test_mcode_label, code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm= '"&objRS2("LabDate")&"' ",conn_tatyana ,1,3

                        Set conn_mind = Server.CreateObject("ADODB.Connection")
						If objRS2("Origin") = "HMC" Then
							conn_mind.Open Session("conn_mindh")
						Else
							conn_mind.Open Session("conn_mind")
						End If
						MRN = "U" & Replace(objRS("HospitalNum"),"-","")

						getLabs()

						Set objRS5 = Server.CreateObject("ADODB.Recordset")
					    objRS5.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and StartDate<='"&Date&"'  and (StopDate >'"&Date&"' or StopDate Is null) order by StartDate" , oConn, 1, 3

                        note = note &"<br>"
						note = note &"<br> Based on your most recent blood levels, no change in immunosuppression medication dosage is recommended at this time. According to our transplant medication records, your current immunosuppression medications are: "
						Do While Not objRS5.EOF
						    if objRS5("Immuno")="Tac" then
						    note = note &"<br>Tacrolimus at "&objRS5("Dose")&" "&objRS5("Frequency")
						    elseif objRS5("Immuno")="Pred" then
						    note = note &"<br>Prednisone at "&objRS5("Dose")&" "&objRS5("Frequency")
						    else
						    note = note &"<br>"&objRS5("Immuno")&" at "&objRS5("Dose")&" "&objRS5("Frequency")
						    End If
						    objRS5.MoveNext
						Loop

					objRS5.Close
					Set objRS5 = Nothing
                        note = note &"<br>"
						Set objREmploy =  Server.CreateObject("ADODB.Recordset")
			    	objREmploy.Open  "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3

						note = note &"<br>If the above dose is not what you are currently taking, please contact your transplant nurse coordinator "&objREmploy("EmployFName")&" "&objREmploy("EmployLName")&", "&objREmploy("Prefixe")&", at "&objREmploy("Phone")&"."

						objREmploy.Close
					Set objREmploy = Nothing
						note = note &"<br>"
						note = note &"<br>"

						note = note &"<br>Sincerely,"
						note = note &"<br>"

						note = note &"<br>"
						note = note &"<br>"&objRS2("MDReview")
						note = note &"<br>University of Washington Kidney Transplant Program"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Cc: UMWC Medical Records (U"&objRS("HospitalNum")&"); DOB: "&objRS("DOB")

						note = note &"<br><br>Pharm, Medications"

							Do While Not objRS1.EOF

								note = note &"<br>"
								note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
								if Len(objRS1("Address1"))>0 then note = note &"<br>"&objRS1("Address1")
								if Len(objRS1("Address2"))>0 then note = note &"<br>"&objRS1("Address2")
								note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")

								objRS1.MoveNext


							Loop
						note = note & "</html>"

	If Request.Form("btnSubmit") = "SEND" Then

	 response.write request.Form("txtNote")
	 objRS1.requery
	                    if not objRS1.EOF then
								if  Len(objRS1("npi"))>0 then npi1=objRS1("npi")
								objRS1.MoveNext
								if not objRS1.EOF then
									if   Len(objRS1("npi"))>0 then npi2=objRS1("npi")
									objRS1.MoveNext
									if not objRS1.EOF then
										if   Len(objRS1("npi"))>0 then npi3=objRS1("npi")
										objRS1.MoveNext
										if not objRS1.EOF then
											if   Len(objRS1("npi"))>0 then npi4=objRS1("npi")

										End If
									End If
								End If
							End If

		patno = "U" & Replace(objRS("HospitalNum"),"-","")
		saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,npi1,npi2,npi3,npi4,"",""



	'Start building the SQL string to update insurance table
						strSQL = "UPDATE ImmunoReview SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
						strSQL = strSQL & ", DatePtNotified = '"& objRS2("DatePtNotified")&" Patient notified by letter on "&Date()&"'"
						strSQL = strSQL & ", PtNotifiedBy = '"& Cstr(UserRS("UserName"))&" "&Now()&"'"
						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" &Request.QueryString("Review")&") "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strSQL
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

else 	%>

    <form action="letterKPNoImmunoChange.asp?ID=<%=Request.QueryString("ID")%>&Review=<%=Request.QueryString("Review")%>" method=post name=frmDisplay ID="Form2">


			<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		<input type=submit name=btnSubmit value="SEND" >
		<input type=hidden name="txtNote" value="<%=note%>" ></form>
<br><br>
		<%response.write note%>

	<%End If


				'Close and dereference database objects

                    'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing

					UserRS.Close
	                Set UserRS = Nothing

				   ' conn_tatyana.Close
				   ' Set conn_tatyana = Nothing
				   conn_mind.Close
	                Set conn_mind = Nothing
					oConn.Close
					Set oConn = Nothing

					Sub getLabs()
							sql = "SELECT DISTINCT LabDate=b.collect_dttm,LabPanel=mb.mcode_label,LabTest=mr.mcode_label,Units=test_units,ref_range,LabValue=r.result,LabValueTxt=trim(isnull(t.lab_result_txt,''))" & _
							" FROM pat_id i1,pat_id i2,lab_batt b,mcode mb,lab_result r LEFT JOIN lab_result_txt t" & _
							" ON r.pat_no = t.pat_no" & _
							" AND r.lab_result_seq = t.lab_result_seq" & _
							" AND t.lab_result_txt_order = 0" & _
							" AND t.note_no = 0," & _
							" mcode mr" & _
							" WHERE i1.id = '" & MRN & "'" & _
							" AND i1.ent_id = i2.ent_id" & _
							" AND i2.id = b.pat_no" & _
							" AND b.collect_dttm between dateadd(hh,-12,'"&objRS2("LabDate")&"') and dateadd(hh,12,'"&objRS2("LabDate")&"')" & _
							" AND b.result_status not in ('P','X')" & _
							" AND b.batt_mcode_seq = mb.mcode_seq" & _
							" AND b.pat_no = r.pat_no" & _
							" AND b.lab_batt_seq = r.lab_batt_seq" & _
							" AND r.test_mcode_seq = mr.mcode_seq" & _
							" ORDER BY LabDate desc,LabPanel,LabTest"
							Set rsm = conn_mind.Execute(sql)
                            If Not rsm.EOF Then
                            	note = note & "<br><b>Current Labs</b><br>" & _
                            	"<table border=1 cellpadding=2 cellspacing=0 width='100%' style='font:8pt Arial'>"
                            End If
                            Do While Not rsm.EOF
								If labDt <> rsm("LabDate") Then
                                	labDt = rsm("LabDate")
                                	note = note &"<tr style='font:9pt Arial'><td colspan=3 align=center><b>"&labDt&"</td></tr>" & _
                                	"<tr style='font:9pt Arial'><td width='20%' ><b>Panel/Test</td><td width='70%'><b>Result</td><td width='10%'><b>Ref. Range</td></tr>"
								End If
								If labPanel <> rsm("LabPanel") Then
                                	labPanel = rsm("LabPanel")
                                	note = note &"<tr><td colspan=3><b>"&labPanel&"</td></tr>"
								End If
								If Len(rsm("LabValue")) > 0 Then
									note = note &"<tr><td >&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									note = note &"<td >"&Round(rsm("LabValue"),2)&" "&rsm("Units")&"</td>"
									note = note &"<td >"&rsm("ref_range")&"</td></tr>"
								ElseIf Len(rsm("LabValueTxt")) > 0 Then
									note = note &"<tr><td >&nbsp;&nbsp;&nbsp;"&rsm("LabTest")&"</td>"
									note = note &"<td >"&rsm("LabValueTxt")&"</td>"
									note = note &"<td >&nbsp;</td></tr>"
								End If
								rsm.MoveNext
							Loop
							note = note & "</table>"

					    	Set rs = oConn.Execute("SELECT * FROM qLabValues" & _
					    	" WHERE PatientID = " & Request.QueryString("ID") & _
					    	" AND LabDate = '" & objRS2("LabDate") & "'")
							If Not rs.EOF Then
							    note = note & "<br><b>Outside Labs</b><br>" & _
                                "<table border=1 cellpadding=2 cellspacing=0 style='font:8pt Arial'>" & _
                                "<tr style='font:9pt Arial'><td colspan=2 align=center><b>"&objRS2("LabDate")&"</td></tr>" & _
                                "<tr style='font:9pt Arial'><td><b>Test</td><td><b>Result</td></tr>"
                            End If
							Do While Not rs.EOF
								note = note &"<tr><td>"&rs("LabType")&"</td>"
								If ISNumeric(rs("LabValue")) Then
									note = note &"<td >"&Round(rs("LabValue"),2)&"</td></tr>"
								Else
									note = note &"<td >"&rs("LabValue")&"</td></tr>"
								End If
								rs.MoveNext
							Loop
							note = note & "</table>"
					End Sub
					%>
					</p>

	</body>

</html>
