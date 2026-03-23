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
                    Dim sql
                    Dim MRN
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
					Dim conn_mindh
					Dim conn_mind
					Dim conn_tatyana
					Dim MindRS
					Dim minduMaxDt
					 Dim mindhMaxDt
					 Dim maxMaxDt
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jstep
					Dim DateOfTx
					Dim maxtiterdate
					Dim maxlabsdate
					Dim MindRS1
					DIm objRSTest
					Dim UserRS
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
					objRS1.Open "Select* from LTFUHBV where Removed='0' and HBIGDiscontinued='0' ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update  table
						strSQL = "UPDATE LTFUHBV SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string
						If Request.Form("txtRemoved"&objRS1("HBVID"))=1 then
						strSQL = strSQL & ", Removed = '1'"
						End IF
						If Request.Form("txtMoved"&objRS1("HBVID"))=1 then
						strSQL = strSQL & ", HBIGDiscontinued = '1'"
						End IF
						If Len(Request.Form("txtComments"&objRS1("HBVID")))>0 then
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("HBVID"))))&"'"
						End If


						'Set the Where clause
						strSQL = strSQL & " Where (HBVID =" & objRS1("HBVID")&") "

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

	'if update the list is requested
			If Request.Form("Action") = "UpdateList" Then
				adCmdText = 1

			'Start building the SQL string to update ImmunoReviewDate table
						strSQL = "UPDATE HBVTreatmentDate SET "

						'Add the value to the SQL string
						strSQL = strSQL & " LastHBVDate = '"&Date&" "&Time&"'"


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



			'update LTFUHBV Table with LastTiterDate
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				'Set required variables
				adCmdText = 1

					objRS1.Open "Select * From qHBVTreatment where HBIGDiscontinued=0 and (LasttiterDate Is Null or Len(LasttiterDate)=0)" , oConn, 1, 3


					Do While not objRS1.EOF

						'Find the last Titer date from 20 days before target date on

						set objRS = Server.CreateObject("ADODB.Recordset")


						maxtiterdate=""
						MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

						  sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm > dateadd(d,-20,'"&objRS1("TargetDate")&"') " & _
		" AND l.test_mcode in ('IUAB')"

						Set mindRS = conn_mind.Execute(sql)
		            minduMaxDt = mindRS("maxDt")
	            	Set mindRS1 = conn_mindh.Execute(sql)
		            mindhMaxDt = mindRS1("maxDt")

						objRS.Open "Select maxDt=isnull(max(LabDate),'1/1/1900') From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate>Dateadd(day,-20,'"&objRS1("TargetDate")&"') and LabNum =109 " , oConn, 1, 3
						maxMaxDt = objRS("maxDt")

						If CDate(minduMaxDt) > CDate(mindhMaxDt) And CDate(minduMaxDt) > CDate(maxMaxDt) Then
		             maxtiterdate = minduMaxDt
		            ElseIf CDate(mindhMaxDt) > CDate(minduMaxDt) And CDate(mindhMaxDt) > CDate(maxMaxDt) Then
		             maxtiterdate = mindhMaxDt
		            Else
		             maxtiterdate = maxMaxDt
		            End If




						objRS.Close
						Set objRS = Nothing
						MindRS.Close
						Set MindRS = Nothing
						MindRS1.Close
						Set MindRS1 = Nothing


						If maxtiterdate<>"1/1/1900"  Then

							strSQL = "UPDATE LTFUHBV SET "

							'Add the value to the SQL string
							strSQL = strSQL & " LastTiterDate = '"&maxtiterdate&"'"
							'Set the Where clause
							strSQL = strSQL & " Where (HBVID =" & objRS1("HBVID")&") "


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

			'update LTFUHBV Table with LastLabsDate
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				'Set required variables
				adCmdText = 1

					objRS1.Open "Select * From qHBVTreatment where HBIGDiscontinued=0 and (LastLabsDate Is Null or Len(LastLabsDate)=0)" , oConn, 1, 3


					Do While not objRS1.EOF

					'Find the last Labs date from 20 days before labs target date on

					set objRS = Server.CreateObject("ADODB.Recordset")

						maxlabsdate=""
						MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

                    sql = "SELECT maxDt=isnull(max(l.collect_dttm),'1/1/1900')" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.collect_dttm > dateadd(d,-20,'"&objRS1("LabsDueDate")&"') " & _
		" AND l.test_mcode in ('IUAB','HBVQNR','HBVPQR','HBAG','HEAB', 'HEAG', 'HBVQR')"

		Set mindRS = conn_mind.Execute(sql)
		            minduMaxDt = mindRS("maxDt")
	            	Set mindRS1 = conn_mindh.Execute(sql)
		            mindhMaxDt = mindRS1("maxDt")

					objRS.Open "Select maxDt=isnull(max(LabDate),'1/1/1900') From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate>Dateadd(day,-20,'"&objRS1("LabsDueDate")&"') and LabNum in (110, 60, 113, 111, 112) " , oConn, 1, 3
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


						If maxlabsdate<>"1/1/1900" Then

							strSQL = "UPDATE LTFUHBV SET "

							'Add the value to the SQL string
							strSQL = strSQL & " LastLabsDate = '"&maxlabsdate&"'"
							'Set the Where clause
							strSQL = strSQL & " Where (HBVID =" & objRS1("HBVID")&") "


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



			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of HBIG Treated Patients</b></font></td>
					</tr>
			</table>
			<form action="HBVlist.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type=submit name="Action" value="UpdateList">
			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From HBVTreatmentDate " , oConn, 1, 3%>
			Last executed on <font color="red"><%=objRS1("LastHBVDate")%></font> </form>
			<%objRS1.Close
			Set objRS1 = Nothing%>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From qHBVTreatment where HBIGDiscontinued=0 order by NurseCoord, LastName ASC,Firstname ASC, TargetDate Asc" , oConn, 1, 3
				%>
			<form action="HBVList.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				<th bgcolor="#dbdbdb"><font size="-1">Move to Discontinued List</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Remove</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></td>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Target Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1" color="red"><i>Titer data here</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Labs Target Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1" color="red"><i>Labs data here</i></font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Nurse Coord</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">HBIG Given</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Review By</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>
			<%If not objRS1.EOF  then
				objRS1.MoveFirst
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

				%>
				<tr><td align="center"><input type=checkbox name="txtMoved<%=objRS1("HBVID")%>" value=1 ></td>

					<td align="center"><input type=checkbox name="txtRemoved<%=objRS1("HBVID")%>" value=1 ></td>
					<td align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=ltfu&page=vbs/LTFU/HBVPatient.asp&HBVID=<%=objRS1("HBVID")%>&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=DateOfTx%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("TargetDate")%></font>&nbsp;</td>
					<td align="center"><font size="-2" color="red"><i><%=objRS1("LastTiterDate")%></i></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("LabsDueDate")%></font>&nbsp;</td>
					<td align="center"><font size="-2" color="red"><i><%=objRS1("LastLabsDate")%></i></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("NurseCoord")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("HBIGDose")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("StaffReview")&" "&objRS1("ReviewDate")%></font>&nbsp;</td>

					<%if Len(objRS1("StaffReview"))>0 then%>
					<td align="center"><font size="-2"><%=objRS1("Comments")%></font>&nbsp;</td>
					<%Else%>
					<td align="center"><font size="-2"><input type=text style="font-size: 7pt"  name="txtComments<%=objRS1("HBVID")%>" value="<%=objRS1("Comments")%>" size=45>&nbsp;</font></td>
					<%End If%>
					</tr>
				<%objRS1.MoveNext
					DateOfTx=""
				Loop%>


			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>

					<%'Verify user access rights


					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE Job='Nurse' and EmployeeLogin = '" &Session("user_id")& "'")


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