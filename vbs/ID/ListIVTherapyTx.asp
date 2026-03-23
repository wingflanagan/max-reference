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
					Dim provName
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
					objRS1.Open "Select * from IDIVTherapy where StopDate is Null ", oConn, 1, 3

					Do While not objRS1.EOF

                        If Len(Request.Form("txtComments"&objRS1("IVID")))>0 or Len(Request.Form("txtMedications"&objRS1("IVID")))>0 or Len(Request.Form("txtLabs"&objRS1("IVID")))>0 then

						'Start building the SQL string to update  table
						strSQL = "UPDATE IDIVTherapy SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("IVID"))))&"'"
                        strSQL = strSQL & ", Medications = '"& Cstr(newstr(Request.Form("txtMedications"&objRS1("IVID"))))&"'"
                        strSQL = strSQL & ", Labs = '"& Cstr(newstr(Request.Form("txtLabs"&objRS1("IVID"))))&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (IVID =" & objRS1("IVID")&") "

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

			        	adCmdText = 1

			            'Start building the SQL string to update ImmunoReviewDate table
						strSQL = "UPDATE IDIVCheckDate SET "

						'Add the value to the SQL string
						strSQL = strSQL & " LastIVCheckDate = '"&Date&" "&Time&"'"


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




		    	'update IDIVTherapy Table with LastLabsDate
			            Set objRS1 = Server.CreateObject("ADODB.Recordset")
				        'Set required variables
				        adCmdText = 1

					objRS1.Open "Select * from max_adm.listIDIVTherapy where PatientType<>'Infectious Disease' " , oConn, 1, 3


					Do While not objRS1.EOF

					'Find the last Labs date with the last 10 days

					set objRS = Server.CreateObject("ADODB.Recordset")

                	maxlabsdate=""
                    MRN = "U" & Replace(objRS1("HospitalNum"),"-","")


					objRS.Open "Select isnull(max(LabDate),'1/1/1900') as maxlabdate From LabValues Where PatientID="&objRS1("PatientID")&"   " , oConn, 1, 3

					sql = "SELECT maxDt=ifnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no"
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
				             objRS4.Open "Select * from IDIVTherapy where PatientID="&objRS1("PatientID")&" and LastLabsDate = '"&maxlabsdate&"'  " , oConn, 1, 3


                               if objRS4.EOF then

                                   'Add check to IDIVTherapy table
                                    strSQL = "UPDATE IDIVTherapy SET "

						            'Add the value to the SQL string
						            strSQL = strSQL & " LastLabsDate= '"&Cstr(maxlabsdate)&"'"

                                    'Set the Where clause
				                    strSQL = strSQL & " Where (IVID =" &objRS1("IVID")&") "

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

                            objRS4.Close
					        Set objRS4 = Nothing

						End If



					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing



			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of IV Therapy Transplant Patients</b></font></td>
					</tr>
			</table>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From IDIVCheckDate " , oConn, 1, 3%>
			<br />Last updated on <font color="red"><%=objRS1("LastIVCheckDate")%></font>
			<%objRS1.Close
			Set objRS1 = Nothing%>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * from max_adm.listIDIVTherapy  where PatientType<>'Infectious Disease' order by Lastname " , oConn, 1, 3

				%>
			<form action="ListIVTherapyTx.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">

				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Organ</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Diagnosis</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Medications</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Labs</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">HomeInfusion</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Next ID Appoint.</font></th>
				<th bgcolor="#dbdbdb"><font size="-1"><i>Last Labs</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1" color="red"><i>Due Date</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1"><i>Anticipated Stop</i></font></th>
			<%If not objRS1.EOF  then

				Do While not objRS1.EOF


					' get scheduled appt date


				  Set MindRS = conn_mind.Execute("SELECT s.appt_start_dttm,prov = p.lname+', '+p.fname+' '+ifnull(p.mname,'')" & _
                    " FROM appt_sch s, appt_res r, prov_alias_id p" & _
                    " WHERE s.pat_no = 'U" & replace(objRS1("HospitalNum"),"-","") & "'" & _
                    " AND s.appt_poc = '075'" & _
                    " AND s.appt_status = 'SCH'" & _
                    " AND s.rev_status = 'A'" & _
                    " AND s.appt_sch_seq = r.appt_sch_seq" & _
                    " AND r.res_seg_type = 'AIP'" & _
                    " AND r.res_id = p.id_value AND p.id_cd = 'EPIC_ID' AND isnull(p.deleted_flag,'N') = 'N'" & _
                    " ORDER BY s.appt_start_dttm")
                    If Not MindRS.EOF Then
                    apptDt = MindRS(0)
                    provName = MindRS(1)
                    Else
                    apptDt = ""
                    provName = ""
                    End If
                    MindRS.Close
                    Set MindRS = Nothing


				%>
				<tr>

					<td align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=infp&page=vbs/ID/IVTherapyManagmt.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center" ><font size="-2"><%=objRS1("Diagnosis")%></font>&nbsp;</td>
					<td align="center"><textarea rows=4 cols=20 name="txtMedications<%=objRS1("IVID")%>"><%=objRS1("Medications")%></textarea></td>
					<td align="center"><textarea rows=4 cols=20 name="txtLabs<%=objRS1("IVID")%>"><%=objRS1("Labs")%></textarea></td>
					<td align="center"><textarea rows=4 cols=20 name="txtComments<%=objRS1("IVID")%>"><%=objRS1("Comments")%></textarea></td>
					<td align="center"><font size="-2"><%=objRS1("HomeInfusion")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=apptDt%> <%if len(provName)>0 then response.write " with "&provName %></font>&nbsp;</td>
					<td align="center"><font size="-2"><i><%=objRS1("LastLabsDate")%></i>&nbsp;</td>
					<%if Len(objRS1("LastLabsDate"))>0 then %>
					    <%if DateAdd("d",7,objRS1("LastLabsDate"))>Now() then%>
					    <td align="center"><font size="-2"><i><%= FormatDateTime(DateAdd("d",7,objRS1("LastLabsDate")),2)%></i>&nbsp;</td>
					    <%else %>
					    <td align="center"><font size="-2" color="red"><i><%= FormatDateTime(DateAdd("d",7,objRS1("LastLabsDate")),2)%></i></font>&nbsp;</td>
					    <%end if%>
					<%else %>
					<td>&nbsp;</td>
					<%end If %>
					<td align="center" ><font size="-2"><%=objRS1("AnticipatedStop")%></font>&nbsp;</td>
					</tr>
				<%objRS1.MoveNext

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
