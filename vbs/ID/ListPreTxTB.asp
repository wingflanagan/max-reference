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




					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



					%>


				<td valign="top" width="597">




			<%adCmdText = 1



			If Request.Form("Action") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.listIDTBTreatment  ", oConn, 1, 3

					Do While not objRS1.EOF

                        If Len(Request.Form("txtTBTreatComment"&objRS1("PatientID")))>0 or Request.Form("txtTreatedForTB"&objRS1("PatientID"))=1 then

						'Start building the SQL string to update  table
						strSQL = "UPDATE IDClinical SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						strSQL = strSQL & ", TBTreatComment = '"& Cstr(newstr(Request.Form("txtTBTreatComment"&objRS1("PatientID"))))&"'"
						If Request.Form("txtTreatedForTB"&objRS1("PatientID"))=1 then
						strSQL = strSQL & ", TreatedForTB = 1"
						End If

						'Set the Where clause
						strSQL = strSQL & " Where (PatientID =" & objRS1("PatientID")&") "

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
					<td><font color="#191995" size=3><b>List of Liver Pre-Transplant Patients and Quantiferon Results</b></font></td>
					</tr>
			</table>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

			if Request.QueryString("ORD")="ST" then
			objRS1.Open "Select * from max_adm.listIDTBTreatment order by PatientStatus, Lastname " , oConn, 1, 3
			Elseif Request.QueryString("ORD")="QUANT" then
			objRS1.Open "Select * from max_adm.listIDTBTreatment order by Quantiferon desc, Lastname " , oConn, 1, 3
			Else
			objRS1.Open "Select * from max_adm.listIDTBTreatment order by Lastname " , oConn, 1, 3
            End If
				%>
			<form action="ListPreTxTB.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">

				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/ListPreTxTB.asp_ORD=ST ><font size="-1">Status</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Nurse Coord</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/ListPreTxTB.asp_ORD=QUANT ><font size="-1">Quantiferon</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">PPD Skin</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">TSpot</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Next Appoint</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Treated/Off List</font></th>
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

					Set objRS3 = Server.CreateObject("ADODB.Recordset")
					objRS3.Open "Select EmployFName, EmployLName from qNurseEmail Where PatientID="&objRS1("PatientID")&" and Organ='Liver'  and Status<>'Inactive' and Status<>'Died' order by ReferralDate Desc " , oConn, 1, 3



				%>
				<tr><td align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=infp&page=vbs/ID/InfectiousDisease.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("PatientStatus")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS3("EmployFName")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("Quantiferon")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("PPDSkinResult")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("TSpotTB")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=apptDt%></font>&nbsp;</td>
					<td align="center" width="14%"><input type=checkbox name="txtTreatedForTB<%=objRS1("PatientID")%>" value=1 ></td>
					<td align="center"><textarea rows=2 cols=40 name=txtTBTreatComment<%=objRS1("PatientID")%>><%=objRS1("TBTreatComment")%></textarea></td>
				</tr>
				<%objRS1.MoveNext

					objRS3.Close
					Set objRS3 = Nothing

				Loop%>


			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>

					<%'Verify user access rights


					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE (Job='Nurse' or Job='ID Reviewer') and EmployeeLogin = '" &Session("user_id")& "'")


					If not UserRS.EOF then%>
					<br /><input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">
					<%End If
					UserRS.Close
					Set UserRS=Nothing%>

					</form>



					<%


					oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing

					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
