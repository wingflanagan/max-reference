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
					Dim conn_mind
					Dim MindRS
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jstep
					Dim DateOfTx
					Dim CurrentDate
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
					objRS1.Open "Select* from max_adm.listHRiskDonorKP  ", oConn, 1, 3

					Do While not objRS1.EOF
						If Request.Form("txtRemoved"&objRS1("TxID"))=1 then

						'Start building the SQL string to update  table
						strSQL = "UPDATE TxKClinical SET "

						strSQL = strSQL & " OnListKHRiskDonor = '0'"


						'Set the Where clause
						strSQL = strSQL & " Where (TxID =" & objRS1("TxID")&") "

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
						End IF
					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

				End If
					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of KP Recipients of High Risk Donors</b></font></td>
					</tr>
			</table>

			<%Set objRS = Server.CreateObject("ADODB.Recordset")
			objRS.Open "Select * From max_adm.listHRiskDonorKP order by TxDate " , oConn, 1, 3%>


			<form action="RecHRiskDonorKP.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				<th bgcolor="#dbdbdb"><font size="-1">Remove</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></td>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result 1</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result 2</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result 3</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result 4</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result 5</font></th>
			<%
				Do While not objRS.EOF
					set objRS3 = Server.CreateObject("ADODB.Recordset")
					Set objRS1 = Server.CreateObject("ADODB.Recordset")



					objRS3.Open "Select * From LabValues Where PatientID="&objRS("PatientID")&" and LabDate>'"&objRS("TxDate")&"' and LabNum in (65, 63, 61, 60, 109, 62,113, 148, 193) " , oConn, 1, 3
					Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result, collect_dttm FROM vw_lab_batt_result_mcode WHERE collect_dttm > '"&objRS("TxDate")&"' and test_mcode IN ('H12ER','HCABR','HBAG','BSAB','IUAB','BCAB','HBVPQR','HBVQR','HCQNR','HRRSLT') and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' ")
					Set MindRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode IN ('H12ER','HCABR','HBAG','BSAB','IUAB','BCAB','HBVPQR','HBVQR','HCQNR','HRRSLT') AND lab_batt.collect_dttm >'"&objRS("TxDate")&"' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' ")

					adVarChar = 200
					adInteger = 3
					adDate = 7


					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adVarChar, 2000

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Open the recordset
					objRS1.Open

					'Loop through the recordset MindRS1 adding each record to the objRS1
					Do While Not MindRS1.EOF
					If Len(MindRS1("lab_result_txt"))>0 Then

						IF MindRS1("code")="H12ER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HCABR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HCV"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HBVsAg"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="BSAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="BCAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HBVcAb"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HBVsAb Intl Units"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HRRSLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HIV RNA"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HCQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HCV PCR"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HBVQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HBV PCR"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = "HBV PCR"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

					End If
					MindRS1.MoveNext
					Loop

					'Loop through the recordset MindRS adding each record to the objRS1
					Do While Not MindRS.EOF
					If Len(MindRS("result")) >0 Then
						IF MindRS("code")="H12ER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HCABR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HCV"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HBVsAg"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BSAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HBVsAb Intl Units"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BCAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HBVcAb"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HRRSLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HIV RNA"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HCQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HCV PCR"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HBVQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HBV PCR"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = "HBV PCR"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

					End If
					MindRS.MoveNext
					Loop

					'Loop through the recordset objRS3 adding each record to the objRS1
					Do While Not objRS3.EOF

						IF objRS3("LabNum")="65" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="63" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HCV"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="60" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVsAg"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="61" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="109" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVsAb Intl Units"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="62" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVcAb"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="193" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HIV RNA"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If

						IF objRS3("LabNum")="148" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HCV PCR"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If

						IF objRS3("LabNum")="113" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBV PCR"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="113" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBV PCR"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If

					objRS3.MoveNext
					Loop


					objRS1.Sort = "LabDate "



				%>
				<tr>
					<td align="center"><input type=checkbox name="txtRemoved<%=objRS("TxID")%>" value=1 ></td>
					<td align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=labs&page=vbs/patient/labvalue.asp&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>><%=objRS("Lastname")&", "&objRS("Firstname")%></a></td>
					<td align="center" width="14%"><font size="-2"><%=objRS("HospitalNum")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS("TxDate")%></font>&nbsp;</td>
					<%Do while not objRS1.EOF
						currentDate=objRS1("LabDate")%>
					<td align="center"><font size="-2">

						<%=objRS1("LabDate")&": "%>
						<%Do while currentDate=objRS1("LabDate")%>
						<%=objRS1("LabNum")&" "&objRS1("LabValue")&", "%>

						<%objRS1.MoveNext
						if objRS1.EOF then exit Do
						Loop%>

					</font>&nbsp;</td>
					<%
						Loop%>


					</tr>
				<%
					objRS1.Close
					Set objRS1 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing


				objRS.MoveNext

				Loop%>


			<%

			objRS.Close
			Set objRS = Nothing%>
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
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


