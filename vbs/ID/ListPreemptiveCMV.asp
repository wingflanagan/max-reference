<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS1bis
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim tatyana
					Dim conn_tatyana
					Dim MindRS
					Dim adVarChar
                    Dim adDate
					Dim istep
					Dim jstep
					Dim DateOfTx
					Dim maxlabdate
					Dim maxlabsdate
					Dim MindRS1
					Dim MyMail
					DIm objRSTest
					Dim UserRS
					Dim MRN
					Dim result
					Dim objRS5
					Dim sql
					Dim apptDt
					Dim maxcollectdate
					Dim previousMeds
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Server.ScriptTimeout = 180

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

If Len(Request.QueryString("ID"))>0 then


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>


				<td valign="top" width="597">
<%Else%>

				<td valign="top" width="597">
<%end If%>



			<%adCmdText = 1



			If Request.Form("Action") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from IDReviewCMV where (Removed=0 ) ", oConn, 1, 3

					Do While not objRS1.EOF

                        If Len(Request.Form("txtComments"&objRS1("CMVID")))>0 then

						'Start building the SQL string to update  table
						strSQL = "UPDATE IDReviewCMV SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("CMVID"))))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (CMVID =" & objRS1("CMVID")&") "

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

                        End If

					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

				End If

	'if update the list is requested
			If Request.Form("Action") = "UpdateList" Then
				adCmdText = 1

			            'Start building the SQL string to update ImmunoReviewDate table
						strSQL = "UPDATE IDCMVCheckDate SET "

						'Add the value to the SQL string
						strSQL = strSQL & " LastCMVCheckDate = '"&Date&" "&Time&"'"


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




			'update IDRreviewCMV Table with LastLabsDate
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				'Set required variables
				adCmdText = 1

					objRS1.Open "Select PatientID, Lastname, Firstname, HospitalNum from PatientDemographic where PreemtiveWeekCMV=1 or ImmunoWeekCMV = 1 " , oConn, 1, 3


					Do While not objRS1.EOF

					'Find the last Labs date with the last 10 days

					set objRS = Server.CreateObject("ADODB.Recordset")

                	maxlabsdate=""
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")


					objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum =42 " , oConn, 1, 3

					sql = "SELECT maxDt=ifnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.test_mcode IN ('CMVQNR','CMQNR')"
		Set mindRS = conn_mind.Execute(sql)
		maxcollectdate = mindRS("maxDt")
		Set mindRS1 = conn_mindh.Execute(sql)
		maxcollectdate1 = mindRS1("maxDt")



					If CDate(maxcollectdate) > CDate(maxcollectdate1) And CDate(maxcollectdate) > CDate(objRS("maxlabdate")) Then
		  maxlabsdate = maxcollectdate
		ElseIf CDate(maxcollectdate1) > CDate(maxcollectdate) And CDate(maxcollectdate1) > CDate(objRS("maxlabdate")) Then
		 maxlabsdate = maxcollectdate1
		Else
		  maxlabsdate = objRS("maxlabdate")
		End If


					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing


						If CDate(maxlabsdate)<>"1/1/1900"  Then

                             Set objRS4 = Server.CreateObject("ADODB.Recordset")
				             objRS4.Open "Select * from IDReviewCMV where PatientID="&objRS1("PatientID")&" and LastCMVLabsDate = '"&maxlabsdate&"'  " , oConn, 1, 3

                            ' see if email reminder has been send if not send if past 6 days due date

                            if FormatDateTime(DateAdd("d",7,CDate(maxlabsdate)),2)=FormatDateTime(Now(),2) then


                                if not objRS4.EOF then

                                    If not objRS4("DueDateEmailed") then

                                    'Add check to IDReviewCMV table
                                    strSQL = "UPDATE IDReviewCMV SET "

						            'Add the value to the SQL string
						            strSQL = strSQL & " DueDateEmailed = 1"

                                    'Set the Where clause
				                    strSQL = strSQL & " Where (CMVID =" & objRS4("CMVID")&") "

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

						             'Email due date reminder


						             Set objRS3 = Server.CreateObject("ADODB.Recordset")
					                objRS3.Open "Select Email, EmployFName, EmployLName from qNurseEmail Where PatientID="&objRS1("PatientID")&" and Organ='Liver'  and Status<>'Inactive' and Status<>'Died' order by ReferralDate Desc " , oConn, 1, 3


						            ' get scheduled appt date
				                     sql = "SELECT min(appt_start_dttm)" & _
				                      " FROM appt_sch" & _
				                     " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				                      " AND appt_poc IN ('046','536','538','535','545','564','565','534','544','537')" & _
				                        " AND rev_status = 'A'" & _
				                     " AND appt_status = 'SCH'"
				                     Set MindRS = conn_mind.Execute(sql)
				                     If Not MindRS.EOF Then
				                     apptDt = MindRS(0)
				                    Else
				                    apptDt = ""
				                  End If
				                  MindRS.Close
				                  Set MindRS = Nothing

						            Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: CMV Preemptive Protocol LAB DUE"
							        myMail.From=Session("user_id")&"@u.washington.edu"
							        myMail.Cc=Session("user_id")&"@u.washington.edu"

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update

							        myMail.TextBody=objRS1("LastName")&", "&objRS1("FirstName")&" U"&objRS1("HospitalNum")&" has labs due TODAY for CMV Preemptive protocol and next appointment scheduled for: "&apptDt

							       If Len(objRS3("Email"))>0 then
							        myMail.To="kbritten@u.washington.edu, "&objRS3("Email")
							        Else
							        myMail.To="kbritten@u.washington.edu"
							        End if
							        'myMail.To="mpeccoud@u.washington.edu"
							        myMail.Send


							        set myMail=nothing
							        objRS3.Close
					                Set objRS3 = Nothing


						        'end of email due date reminder


                                     End If
                                End If

                            End If


                            if objRS4.EOF then

                                Set objRS5 = Server.CreateObject("ADODB.Recordset")
				                objRS5.Open "Select Medications from IDReviewCMV where PatientID="&objRS1("PatientID")&" order by LastCMVLabsDate desc  " , oConn, 1, 3
                                if not objRS5.EOF then
                                previousMeds = objRS5("Medications")
                                Else
                                previousMeds =""
                                End IF
                                objRS5.Close
					            Set objRS5 = Nothing

                                strInsert = "INSERT INTO IDReviewCMV (PatientID,  LastCMVLabsDate, Removed, Medications "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(maxlabsdate)&"', '0',  '" & previousMeds&"'  "

                                if FormatDateTime(DateAdd("d",7,CDate(maxlabsdate)),2)=FormatDateTime(Now(),2) then
                                strInsert = strInsert & ", DueDateEmailed"
					            strValues = strValues &", 1 "
                                Else
                                strInsert = strInsert & ", DueDateEmailed"
					            strValues = strValues &", 0 "
                                End If

						        'Create the command object
						        Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strInsert &") "& strValues &")"
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing

						        'Email due date reminder
						        if FormatDateTime(DateAdd("d",7,CDate(maxlabsdate)),2)=FormatDateTime(Now(),2) then

						             Set objRS3 = Server.CreateObject("ADODB.Recordset")
					                objRS3.Open "Select Email, EmployFName, EmployLName from qNurseEmail Where PatientID="&objRS1("PatientID")&" and Organ='Liver'  and Status<>'Inactive' and Status<>'Died' order by ReferralDate Desc " , oConn, 1, 3


						            ' get scheduled appt date
				                     sql = "SELECT min(appt_start_dttm)" & _
				                      " FROM appt_sch" & _
				                     " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				                      " AND appt_poc IN ('046','536','538','535','545','564','565','534','544','537')" & _
				                        " AND rev_status = 'A'" & _
				                     " AND appt_status = 'SCH'"
				                     Set MindRS = conn_mind.Execute(sql)
				                     If Not MindRS.EOF Then
				                     apptDt = MindRS(0)
				                    Else
				                    apptDt = ""
				                  End If
				                  MindRS.Close
				                  Set MindRS = Nothing

						            Set myMail=CreateObject("CDO.Message")
							        myMail.Subject="MAX: CMV Preemptive Protocol LAB DUE"
							        myMail.From=Session("user_id")&"@u.washington.edu"
							        myMail.Cc=Session("user_id")&"@u.washington.edu"

							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							        'Name or IP of Remote SMTP Server
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							        'Server port (typically 25)
							        myMail.Configuration.Fields.Item _
							        ("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							        myMail.Configuration.Fields.Update

							        myMail.TextBody=objRS1("LastName")&", "&objRS1("FirstName")&" U"&objRS1("HospitalNum")&" has labs due TODAY for CMV Preemptive protocol and next appointment scheduled for: "&apptDt

							       If Len(objRS3("Email"))>0 then
							        myMail.To="kbritten@u.washington.edu, "&objRS3("Email")
							        Else
							        myMail.To="kbritten@u.washington.edu"
							        End if
							        'myMail.To="mpeccoud@u.washington.edu"
							        myMail.Send


							        set myMail=nothing
							        objRS3.Close
					                Set objRS3 = Nothing

						        End If
						        'end of email due date reminder

                            End If

                            objRS4.Close
					        Set objRS4 = Nothing

						End If



					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing



			End If



			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of Preemptive CMV Patients</b></font></td>
					</tr>
			</table>
			<form action="ListPreemptiveCMV.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name="Action" value="UpdateList">
			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From IDCMVCheckDate " , oConn, 1, 3%>
			Last executed on <font color="red"><%=objRS1("LastCMVCheckDate")%></font></form>
			<%objRS1.Close
			Set objRS1 = Nothing%>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select PatientID, HospitalNum, Lastname, Firstname, PatientType from max_adm.qActiveReferrals where PreemtiveWeekCMV=1 order by Lastname " , oConn, 1, 3

				%>
			<form action="ListPreemptiveCMV.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">

				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">CAPSIL</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Next Appoint</font></th>
				<th bgcolor="#dbdbdb"><font size="-1"><i>Last CMV PCR</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1" color="green"><i>Result</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1" color="red"><i>Due Date</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Nurse Coord</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Reviewed By</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>
			<%If not objRS1.EOF  then

				Do While not objRS1.EOF

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from listAnniversaryOutsideTx Where PatientID="&objRS1("PatientID")&" " , oConn, 1, 3
					If objRS1("PatientType")="Outside Tx" and not objRS.EOF then
						DateOfTx=objRS("TxDate")
					End If
					objRS.Close
					Set objRS = Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select TxID, TxDate, ReferralID, LiverType From Transplants Where PatientID="&objRS1("PatientID")&" and Len(LiverType)>0 order by TxDate Desc" , oConn, 1, 3
					If not objRS.EOF then
						DateOfTx=objRS("TxDate")
					End If
					objRS.Close
					Set objRS = Nothing

					' get scheduled appt date
				  sql = "SELECT min(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc IN ('046','536','538','535','545','564','565','534','544','537')" & _
				  " AND rev_status = 'A'" & _
				  " AND appt_status = 'SCH'"
				  Set MindRS = conn_mind.Execute(sql)
				  If Not MindRS.EOF Then
				    apptDt = MindRS(0)
				  Else
				    apptDt = ""
				  End If
				  MindRS.Close
				  Set MindRS = Nothing

					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select EmployFName, EmployLName from qNurseEmail Where PatientID="&objRS1("PatientID")&" and Organ='Liver'  and Status<>'Inactive' and Status<>'Died' order by ReferralDate Desc " , oConn, 1, 3

					Set objRS4 = Server.CreateObject("ADODB.Recordset")
					objRS4.Open "Select * From IDReviewCMV where PatientID ="&objRS1("PatientID")&" and  (Removed=0  ) order by LastCMVLabsDate desc" , oConn, 1, 3

                     result = ""

			        If not objRS4.EOF then

			        set objRS5 = Server.CreateObject("ADODB.Recordset")
				    objRS5.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '" & objRS4("LastCMVLabsDate") & "' and LabNum =42 " , oConn, 1, 3
				    if not objRS5.EOF then

			            result = objRS5("LabValue")

			        End If
			        objRS5.Close
					Set objRS5 = Nothing

					if len(result)=0 then


			        MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

			            sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, result=ifnull(r.result,-1),result_txt=trim(ifnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm = '" & objRS4("LastCMVLabsDate") & "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode IN ('CMVQNR','CMQNR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"


                	    Set MindRS = conn_mind.Execute(sql)
						if not MindRS.EOF then

					     If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2))&" "&MindRS("test_units")
					     ElseIf Len(MindRS("result_txt")) > 0 Then
					        result = MindRS("result_txt")
					        If IsNumeric(result) Then
					         result = Round(result,2)&" "&MindRS("test_units")
					        End If
					     End If
					    End If

					    MindRS.Close
					    Set MindRS = Nothing

					   If Len(result)=0 then
					     Set MindRS1 = conn_mindh.Execute(sql)

					     if not MindRS1.EOF then

					     If MindRS1("result") > -1 Then
					     result = Cstr(Round(MindRS1("result"),2))&" "&MindRS1("test_units")
					   ElseIf Len(MindRS1("result_txt")) > 0 Then
					     result = MindRS1("result_txt")
					     If IsNumeric(result) Then
					       result = Round(result,2)&" "&MindRS1("test_units")
					     End If
					   End If

					   End If
					    MindRS1.Close
					    Set MindRS1 = Nothing
					    End If

			        End If
			        End If



					Set objRS5 = Server.CreateObject("ADODB.Recordset")
					objRS5.Open "Select * from Protocols Where PatientID =" & objRS1("PatientID") &"  and (StopDate is null or StopDate>'"&Date()&"')  and (  Type= 'CAPSIL' ) " , oConn, 1, 3

				%>
				<tr>

					<td align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=infp&page=vbs/ID/CMVResults.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%if not objRS5.EOF then response.write "Yes" %></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=DateOfTx%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=apptDt%></font>&nbsp;</td>
					<td align="center"><font size="-2"><i><%if not objRS4.EOF then response.write objRS4("LastCMVLabsDate")%></i>&nbsp;</td>
					<td align="center"><font size="-2" color="green"><i><%=result%></i></font>&nbsp;</td>
					<%if not objRS4.EOF then %>
					    <%if DateAdd("d",7,objRS4("LastCMVLabsDate"))>Now() then%>
					    <td align="center"><font size="-2"><i><%= FormatDateTime(DateAdd("d",6,objRS4("LastCMVLabsDate")),2)%></i>&nbsp;</td>
					    <%else %>
					    <td align="center"><font size="-2" color="red"><i><%= FormatDateTime(DateAdd("d",6,objRS4("LastCMVLabsDate")),2)%></i></font>&nbsp;</td>
					    <%end if%>
					<%else %>
					<td>&nbsp;</td>
					<%end If %>
					<td align="center"><font size="-2"><%if not objRS3.EOF then response.write objRS3("EmployFName")&" "&objRS3("EmployLName")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("StaffReview")&" "&objRS4("ReviewDate")%></font>&nbsp;</td>

					<%if not objRS4.EOF then%>

					<td align="center"><textarea rows=2 cols=40 name=txtComments<%=objRS4("CMVID")%>><%=objRS4("Comments")%></textarea></td>
					<%else %>
					<td>&nbsp;</td>
					<%End If%>
					</tr>
				<%objRS1.MoveNext
					DateOfTx=""
					objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					objRS5.Close
					Set objRS5 = Nothing
				Loop%>


			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>

					<%'Verify user access rights


					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE (Job='Nurse' or Job='ID Reviewer') and EmployeeLogin = '" &Session("user_id")& "'")


					If not UserRS.EOF then%>
					<input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">
					<%End If
					UserRS.Close
					Set UserRS=Nothing%>

					</form>



					<%

					If Len(Request.QueryString("ID"))>0 then
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
					End If
					oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
