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
					Dim mindRS
					Dim adVarChar
					Dim DaysFromTx
                    Dim adDate
                    Dim maxMaxDt
					Dim istep
					Dim jstep
					Dim DateOfTx
					Dim maxlabdate
					Dim maxlabsdate
					Dim mindRS1
					Dim MyMail
					DIm objRSTest
					Dim UserRS
					Dim MRN
					Dim result
					Dim objRS5
					Dim sql
					Dim apptDt
					Dim minduMaxDt
					Dim mindhMaxDt
					Dim txorgan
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


					 'Verify user access rights
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE (Job='Nurse' or Job='ID Reviewer') and EmployeeLogin = '" &Session("user_id")& "'")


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
					objRS1.Open "Select * from max_adm.listIDReviewEBV where (Removed=0 ) ", oConn, 1, 3

					Do While not objRS1.EOF

                      	'Start building the SQL string to update  table
						strSQL = "UPDATE IDReviewEBV SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("EBVID"))))&"'"
						If Request.Form("txtReviewed"&objRS1("EBVID"))=1 Then
						strSQL = strSQL & ", StaffReview = '"& Cstr(UserRS("EmployFName")&" "&UserRS("EmployLName"))&"'"
						strSQL = strSQL & ", ReviewDate = '"&Date&"'"
						End If


						'Set the Where clause
						strSQL = strSQL & " Where (EBVID =" & objRS1("EBVID")&") "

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



					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

				End If

	'update IDReviewEBV Table with LastEBVLabsDate
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				'Set required variables
				    adCmdText = 1

					objRS1.Open "Select * From max_adm.listIDReviewEBV where (LastEBVLabsDate Is Null or Len(LastEBVLabsDate)=0)" , oConn, 1, 3


					Do While not objRS1.EOF

					set objRS = Server.CreateObject("ADODB.Recordset")



					maxlabsdate=""
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")


		            sql = "SELECT maxDt=isnull(max(b.collect_dttm),'1/1/1900')" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('EBVQNR','EBQNR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"


                    Set mindRS = conn_mind.Execute(sql)
		            minduMaxDt = mindRS("maxDt")
	            	Set mindRS1 = conn_mindh.Execute(sql)
		            mindhMaxDt = mindRS1("maxDt")


					objRS.Open "Select maxDt=isnull(max(LabDate),'1/1/1900') From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum = 165 " , oConn, 1, 3
					maxMaxDt = objRS("maxDt")


                    If CDate(minduMaxDt) > CDate(mindhMaxDt) And CDate(minduMaxDt) > CDate(maxMaxDt) Then
		             maxlabsdate = minduMaxDt
		            ElseIf CDate(mindhMaxDt) > CDate(minduMaxDt) And CDate(mindhMaxDt) > CDate(maxMaxDt) Then
		             maxlabsdate = mindhMaxDt
		            Else
		             maxlabsdate = maxMaxDt
		            End If


					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing


					If maxlabsdate<>"1/1/1900"   Then

						    'Check if this labsDate is already reported in IDReviewEBV table
					        Set objRS =  Server.CreateObject("ADODB.Recordset")
					        objRS.Open "Select* from IDReviewEBV where LastEBVLabsDate = '"&maxlabsdate&"' and PatientID="&objRS1("PatientID")&"   ", oConn, 1, 3

                            If objRS.EOF then

							            strSQL = "UPDATE IDReviewEBV SET "

							            'Add the value to the SQL string
							            strSQL = strSQL & " LastEBVLabsDate = '"&maxlabsdate&"'"
							            'Set the Where clause
							            strSQL = strSQL & " Where (EBVID =" & objRS1("EBVID")&") "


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


							            If objRS1("Organ")="VCA" or objRS1("Organ")="Lung" or objRS1("Organ")="Heart" then
							                txorgan=objRS1("Organ")
                    					    Set objRS3 = Server.CreateObject("ADODB.Recordset")
					                        objRS3.Open "Select TxID, TxDate From "&txorgan&"Transplants Where TxID="&objRS1("TxID")&" " , oConn, 1, 3

					                        If not objRS3.EOF then
						                        DaysFromTx=DateDiff("d",objRS3("TxDate"),Date())
					                        End If
					                        objRS3.Close
					                        Set objRS3 = Nothing

					                   Else

					                        Set objRS3 = Server.CreateObject("ADODB.Recordset")
					                        objRS3.Open "Select TxID, TxDate From Transplants Where TxID='"&objRS1("TxID")&"' " , oConn, 1, 3

					                        If not objRS3.EOF then
						                        DaysFromTx=DateDiff("d",objRS3("TxDate"),Date())
					                        End If
					                        objRS3.Close
					                        Set objRS3 = Nothing

					                    End If

							       If DaysFromTx<400 then

							            'Insert next due labs record
							            If  DaysFromTx<91 then
							                strInsert = "Insert into IDReviewEBV (PatientID, NextDueDate,Organ,TxID "
						                    strValues = "Values (" &CStr(objRS1("PatientID")) & ", '" &CStr(maxlabsdate+14)&"','"&objRS1("Organ")&"', '"&objRS1("TxID")&"' "
                                        elseif DaysFromTx>=91 and DaysFromTx<182 then
                                            strInsert = "Insert into IDReviewEBV (PatientID, NextDueDate,Organ,TxID "
						                    strValues = "Values (" &CStr(objRS1("PatientID")) & ", '" &CStr(maxlabsdate+30)&"','"&objRS1("Organ")&"', '"&objRS1("TxID")&"' "
                                        elseif DaysFromTx>=182 and DaysFromTx<400 then
                                            strInsert = "Insert into IDReviewEBV (PatientID, NextDueDate,Organ,TxID "
						                    strValues = "Values (" &CStr(objRS1("PatientID")) & ", '" &CStr(maxlabsdate+91)&"','"&objRS1("Organ")&"', '"&objRS1("TxID")&"' "
                                        End If

						                    strInsert = strInsert & ", Removed"
						                    strValues = strValues &", '0' "


						                    'Create the command object
						                    Set objCmd = Server.CreateObject("ADODB.Command")

						                    'Set the command object properties
						                    Set objCmd.ActiveConnection = oConn
						                    objCmd.CommandText = strInsert &") "& strValues &")"
						                    objCmd.CommandType = adCmdText

						                    'Execute the command
						                    objCmd.Execute
						                    'Close and dereference database objects
						                    Set objCmd = Nothing

						             End If

						        End If
						        objRS.Close
					            Set objRS = Nothing

						End If



					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing



			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>EBV Patient Monitoring in SOT</b></font></td>
					</tr>
			</table>
			<br />
			<b>Monitoring & Preemptive Therapy</b>
			<br />
			<li>EBV D+/R-: all patients monitored for 1 year with plasma EBV qPCR
			<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- Every 2 weeks for the first 3 months, then monthly until month 6, and then at months 9 and 12
			<br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;- For primary infection (EBV PCR+)

			    <br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Assess for clinical signs & symptoms and for evidence of PTLD
			    <br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Consider reduction in immunosuppression as clinically appropriate
		        <br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Consider antiviral therapy (high-dose acyclovir or valacyclovir or valganiciclovir/IV ganciclovir) if
		        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;symptomatic
		        <br />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Monitor EBV PCR q week until resolution of viremia

			<br /><li>EBV R+: no routine monitoring (only for symptoms/signs as clinically indicated)</li>
			<br />
			<br />
            <b>Prophylaxis</b>
            <br />
            <li>No routine EBV-specific prophylaxis recommended (ie. no use of ganiclovir/valganciclovir unless indicated for CMV)</li>


			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * from max_adm.listIDReviewEBV order by LastEBVLabsDate desc, NextDueDate " , oConn, 1, 3

				%>
			<form action="ListPreemptiveEBV.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
                <th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Organ</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1"><i>Last EBV PCR</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1" ><i>Result</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Review</font></th>
				<th bgcolor="#dbdbdb"><font size="-1" color="red"><i>Due Date</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Next Appoint</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>


			<%If not objRS1.EOF  then

				Do While not objRS1.EOF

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


					result = ""


			        set objRS5 = Server.CreateObject("ADODB.Recordset")
				    objRS5.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate = '" & objRS1("LastEBVLabsDate") & "' and LabNum =165 " , oConn, 1, 3
				    if not objRS5.EOF then

			            result = objRS5("LabValue")

			        End If
			        objRS5.Close
					Set objRS5 = Nothing

					if len(result)=0 then


			                MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

			                    sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,test_units, result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		        " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		        " LEFT JOIN lab_result_txt t" & _
            		        " ON r.pat_no = t.pat_no" & _
            		        " AND r.lab_result_seq = t.lab_result_seq" & _
            		        " AND t.lab_result_txt_order = 0" & _
            		        " AND t.note_no = 0" & _
            		        " AND t.lab_result_txt not like '%Wrong test%'" & _
            		        " AND t.lab_result_txt not like '%Canceled%'" & _
            		        " AND t.lab_result_txt not like '%Data entry correction%'," & _
            		        " mcode m" & _
            		        " WHERE i1.id = '" & MRN & "'" & _
            		        " AND i1.ent_id = i2.ent_id" & _
            		        " AND i2.id = b.pat_no " & _
            		        " AND b.collect_dttm = '" & objRS1("LastEBVLabsDate") & "'" & _
            		        " AND b.pat_no = r.pat_no" & _
            		        " AND b.lab_batt_seq = r.lab_batt_seq" & _
            		        " AND m.mcode IN ('EBVQNR','EBQNR')"& _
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

				%>
				<%Set objRS = Server.CreateObject("ADODB.Recordset")
    			objRS.Open "Select * from IDReviewEBV where PatientID='"&objRS1("PatientID")&"' order by LastEBVLabsDate desc " , oConn, 1, 3
				%>
				<tr>
                    <td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=infp&page=vbs/ID/preemptiveEBVPatient.asp&Tx=<%=objRS1("TxID")%>&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center" width="14%"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center" width="14%"><font size="-2"><%=objRS1("TxDate")%></font>&nbsp;</td>
					<%if Len(objRS1("LastEBVLabsDate"))>0 then %>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><i><%=objRS1("LastEBVLabsDate")%></i>&nbsp;</td>
					<%else %>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><i><%=objRS("LastEBVLabsDate")%></i>&nbsp;</td>
					<%end if %>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2" ><i><%=result%></i></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2">
					<%if Len(objRS1("LastEBVLabsDate"))>0 then %>
					<input type=checkbox name="txtReviewed<%=objRS1("EBVID")%>" value=1 >
					<%end If %>
					</font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><i><%=FormatDateTime(objRS1("NextDueDate"),2)%></i>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><%=apptDt%></font>&nbsp;</td>

					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#F3D5D5" else if not ISNULL(objRS1("LastEBVLabsDate")) then response.write "bgcolor=#D5F3D8" %> align="center"><textarea rows=2 cols=40 name=txtComments<%=objRS1("EBVID")%>><%=objRS1("Comments")%></textarea></td>

				</tr>


				<%objRS.Close
			   Set objRS = Nothing

				objRS1.MoveNext
				Loop%>

			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>
                    <br /><br />
					<%

					If not UserRS.EOF then%>
					<input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">
					<%End If
					%>

					</form>

                    <form target="report" action="listAllPreemptiveEBV.asp" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Report of All Patients" ></form>

					<%

					If Len(Request.QueryString("ID"))>0 then
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
					End If

					UserRS.Close
					Set UserRS=Nothing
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
