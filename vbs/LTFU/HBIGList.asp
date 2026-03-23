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
                    Dim MRN
                    Dim sql
                    Dim conn_mindh
					Dim adDate
					DIm DaysFromTx
					Dim istep
					Dim jstep
					Dim DateOfTx
					 Dim minduMaxDt
					 Dim mindhMaxDt
					 Dim maxMaxDt
					Dim maxlabdate
					Dim maxlabsdate
					Dim MindRS1
					DIm objRSTest
					Dim UserRS
					Dim TiterLevel
					Dim result
					Dim PCRResult
					Dim DNAResult
					Dim HBVsagResult
					Dim HBVeabResult
					Dim HBVeagResult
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
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE (Job='Nurse' or Job='PCC') and EmployeeLogin = '" &Session("user_id")& "'")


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
					objRS1.Open "Select* from LTFUHBV where ReviewDate Is Null and  Removed='0'  ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update  table
						strSQL = "UPDATE LTFUHBV SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string

						If Request.Form("txtHBIGDiscontinued"&objRS1("HBVID"))=1 then
						strSQL = strSQL & ", HBIGDiscontinued = '0'"
						else
						strSQL = strSQL & ", HBIGDiscontinued = '1'"
						End IF
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("HBVID"))))&"'"
						If Request.Form("txtReviewed"&objRS1("HBVID"))=1 Then
						strSQL = strSQL & ", StaffReview = '"& Cstr(UserRS("EmployFName")&" "&UserRS("EmployLName"))&"'"
						strSQL = strSQL & ", ReviewDate = '"&Date&"'"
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



			    'update LTFUHBV Table with LastLabsDate
				Set objRS1 = Server.CreateObject("ADODB.Recordset")
				'Set required variables
				adCmdText = 1

					objRS1.Open "Select * From max_adm.qHBVUpdate where (LastLabsDate Is Null or Len(LastLabsDate)=0)" , oConn, 1, 3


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
            		" AND t.lab_result_txt not like '%Duplicate request%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('IUAB','HBVQNR','HBVPQR','HBAG','HEAB', 'HEAG', 'HBVQR','HBAGX')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"


                    Set mindRS = conn_mind.Execute(sql)
		            minduMaxDt = mindRS("maxDt")
	            	Set mindRS1 = conn_mindh.Execute(sql)
		            mindhMaxDt = mindRS1("maxDt")


					objRS.Open "Select maxDt=isnull(max(LabDate),'1/1/1900') From LabValues Where PatientID="&objRS1("PatientID")&"  and LabNum in (109, 110, 60, 113, 111, 112) " , oConn, 1, 3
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

						    'Check if this labsDate is already reported in LTFUHBV table
					        Set objRS =  Server.CreateObject("ADODB.Recordset")
					        objRS.Open "Select* from LTFUHBV where LastLabsDate = '"&maxlabsdate&"' and PatientID="&objRS1("PatientID")&"   ", oConn, 1, 3

                            If objRS.EOF then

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
							            'objCmd3.Execute

							            'Close and dereference database objects
							            Set objCmd3 = Nothing



							            Set objRS3 = Server.CreateObject("ADODB.Recordset")
					                    objRS3.Open "Select * from listAnniversaryOutsideTx Where PatientID="&objRS1("PatientID")&" " , oConn, 1, 3
					                    If objRS1("PatientType")="Outside Tx" and not objRS3.EOF then
						                    DaysFromTx=DateDiff("d",objRS3("TxDate"),Date())
					                    End If
					                    objRS3.Close
					                    Set objRS3 = Nothing

					                    Set objRS3 = Server.CreateObject("ADODB.Recordset")
					                    objRS3.Open "Select TxID, TxDate, ReferralID, LiverType From Transplants Where PatientID="&objRS1("PatientID")&" and Len(LiverType)>0 order by TxDate Desc" , oConn, 1, 3
					                    If not objRS3.EOF then
						                    DaysFromTx=DateDiff("d",objRS3("TxDate"),Date())
					                    End If
					                    objRS3.Close
					                    Set objRS3 = Nothing



							            'Insert next due labs record
							            If objRS1("HBIGDiscontinued") or DaysFromTx>730 then
							                strInsert = "Insert into LTFUHBV (PatientID, LabsDueDate,HBIGDiscontinued"
						                    strValues = "Values (" &CStr(objRS1("PatientID")) & ", '" &CStr(maxlabsdate+90)&"','1' "
                                        else
                                            strInsert = "Insert into LTFUHBV (PatientID, LabsDueDate, HBIGDiscontinued"
						                    strValues = "Values (" &CStr(objRS1("PatientID")) & ", '" &CStr(maxlabsdate+30)&"','0' "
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
						                    'objCmd.Execute
						                    'Close and dereference database objects
						                    Set objCmd = Nothing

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
					<td><font color="#191995" size=3><b>LTFU Hepatitis B Treatment List of Patients</b></font></td>
					</tr>
			</table>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From qHBVTreatment  order by LastLabsDate desc,LabsDueDate " , oConn, 1, 3
				%>
			<form action="HBIGList.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				<th bgcolor="#dbdbdb"><font size="-1">HBIG Treated</font></td>
				<th bgcolor="#dbdbdb"><font size="-1">Donor POS</font></td>
				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></td>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Next Due Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1"><i>Last Labs Date</i></th>
				<th bgcolor="#dbdbdb"><font size="-1"><i>Lab Results</i></th>
				<th bgcolor="#dbdbdb"><font size="-1">Nurse Coord</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Review</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Letter</font></th>
			<%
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


					adVarChar = 200
					adInteger = 3
					adDate = 7

				set objRS = Server.CreateObject("ADODB.Recordset")
				Set objRS3 = Server.CreateObject("ADODB.Recordset")

				'Our LabValue or result field
        				objRS3.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS3.Fields.Append "LabNum", adInteger, 15


					'Open the recordset
					objRS3.Open

				MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

				 sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Duplicate request%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.collect_dttm = '"&objRS1("LastLabsDate")&"'   " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('IUAB','HBVQNR','HBVPQR','HBAG','HEAB', 'HEAG', 'HBVQR','HBAGX')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"

            		Set MindRS = conn_mind.Execute(sql)

				'Loop through the recordset amalgaRS adding each record to the objRS3
					 Do While Not MindRS.EOF
					result = ""
					   If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2))
					   ElseIf Len(MindRS("result_txt")) > 0 Then
					     result = MindRS("result_txt")
					     If IsNumeric(result) Then
					       result = Round(result,2)
					     End If
					   End If

					   If Len(result) > 0 Then


						IF mindRS("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		 objRS3("LabValue") = result
							objRS3("LabNum") = 109

        						objRS3.Update
						End If
						IF mindRS("code")="HBVQNR" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		objRS3("LabValue") = result
							objRS3("LabNum") = 110

        						objRS3.Update
						End If
						IF mindRS("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 113

        						objRS3.Update
						End If
                        IF mindRS("code")="HBVQR" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 113

        						objRS3.Update
						End If
						IF mindRS("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 60

        						objRS3.Update
						End If
						IF mindRS("code")="HBAGX" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 60

        						objRS3.Update
						End If
						IF mindRS("code")="HEAB" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		objRS3("LabValue") = result
							objRS3("LabNum") = 111

        						objRS3.Update
						End If
						IF mindRS("code")="HEAG" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		objRS3("LabValue") = result
							objRS3("LabNum") = 112

        						objRS3.Update
						End If
					End If
					mindRS.MoveNext
					Loop

                    mindRS.Close
					Set mindRS = Nothing


					Set MindRS = conn_mindh.Execute(sql)

				'Loop through the recordset amalgaRS adding each record to the objRS3
					 Do While Not MindRS.EOF
					result = ""
					   If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2))
					   ElseIf Len(MindRS("result_txt")) > 0 Then
					     result = MindRS("result_txt")
					     If IsNumeric(result) Then
					       result = Round(result,2)
					     End If
					   End If

					   If Len(result) > 0 Then


						IF mindRS("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		 objRS3("LabValue") = result
							objRS3("LabNum") = 109

        						objRS3.Update
						End If
						IF mindRS("code")="HBVQNR" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		objRS3("LabValue") = result
							objRS3("LabNum") = 110

        						objRS3.Update
						End If
						IF mindRS("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 113
								objRS3.Update
						End If
                        IF mindRS("code")="HBVQR" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 113
								objRS3.Update
						End If
						IF mindRS("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 60
								objRS3.Update
						End If
						IF mindRS("code")="HBAGX" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					   		objRS3("LabValue") = result
							objRS3("LabNum") = 60
								objRS3.Update
						End If
						IF mindRS("code")="HEAB" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		objRS3("LabValue") = result
							objRS3("LabNum") = 111
								objRS3.Update
						End If
						IF mindRS("code")="HEAG" THEN
							'Create a new row in our recordset
     					   		objRS3.AddNew
     					  		objRS3("LabValue") = result
							objRS3("LabNum") = 112
								objRS3.Update
						End If
					End If
					mindRS.MoveNext
					Loop

                    mindRS.Close
					Set mindRS = Nothing

                    objRS.Open "Select * From LabValues Where PatientID="&objRS1("PatientID")&" and LabDate='"&objRS1("LastLabsDate")&"' and LabNum in (109, 110, 60, 113, 111, 112)  order by LabDate DESC" , oConn, 1, 3


					'Loop through the recordset objRS adding each record to the objRS3
					Do While Not objRS.EOF
					'Create a new row in our recordset
     					objRS3.AddNew
     					objRS3("LabValue") = objRS("LabValue")
						objRS3("LabNum") = objRS("LabNum")
						objRS3.Update
					objRS.MoveNext
					Loop



				If not objRS3.EOF  then


					objRS3.MoveFirst

					Do While Not objRS3.EOF

					If objRS3("LabNum")=109 then
						TiterLevel = objRS3("LabValue")
					End If

					If objRS3("LabNum")=60 then
						HBVsagResult = objRS3("LabValue")
					End If

					If objRS3("LabNum")=111 then
						HBVeabResult = objRS3("LabValue")
					End If
					If objRS3("LabNum")=112 then
						HBVeagResult = objRS3("LabValue")
					End If
                    If objRS3("LabNum")=110 then
						DNAResult = objRS3("LabValue")
					End If
					If objRS3("LabNum")=113 then
						PCRResult = objRS3("LabValue")
					End If

					objRS3.MoveNext
					Loop

					objRS.Close
					Set objRS = Nothing
					objRS3.Close
					Set objRS3 = Nothing


				End If



				%>
				<tr>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><input type=checkbox name="txtHBIGDiscontinued<%=objRS1("HBVID")%>" value=1 <%if not objRS1("HBIGDiscontinued") then response.write "checked" %>></td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><input type=checkbox disabled=disabled  <%if  objRS1("LHBcAbV")="POS" then response.write "checked" %>></td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center" width="14%"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=ltfu&page=vbs/LTFU/HBIGPatient.asp&HBVID=<%=objRS1("HBVID")%>&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><%=DateOfTx%></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><%=FormatDateTime(objRS1("LabsDueDate"),2)%></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><i><%=objRS1("LastLabsDate")%></i></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><%If Len(HBVeabResult)>0 then response.write "HBVeab="& HBVeabResult%><%If Len(HBVeagResult)>0 then response.write " HBVeag="& HBVeagResult%><%If Len(HBVsagResult)>0 then response.write " HBVsag="& HBVsagResult%><%If Len(DNAResult)>0 then response.write " DNA="&DNAResult%><%If Len(PCRResult)>0 then response.write " PCR="&PCRResult%><%If Len(TiterLevel)>0 then response.write " Titer="&TiterLevel%></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><%=objRS1("NurseCoord")%></font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2">

					<%if Len(objRS1("LastLabsDate"))>0 then %>
					<input type=checkbox name="txtReviewed<%=objRS1("HBVID")%>" value=1 >
					<%end If %>
					</font>&nbsp;</td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#FCD3D3" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center"><font size="-2"><input type=text style="font-size: 7pt"  name="txtComments<%=objRS1("HBVID")%>" value="<%=objRS1("Comments")%>" size=45>&nbsp;</font></td>
					<td <%if objRS1("DaysFromTarget")<"0" and ISNULL(objRS1("LastLabsDate")) then response.write "bgcolor=#F3D5D5" else if not objRS1("HBIGDiscontinued") then response.write "bgcolor=#D5DCF3" else if objRS1("LHBcAbV")="POS" then response.write "bgcolor=#D5F3D8" %> align="center" width="14%"><a target="report" href=<%=Session("maxUrl")%>letterHBVTreatment.asp?ID=<%=objRS1("PatientID")%>>Preview_Letter</a></td>

					</tr>
				<%objRS1.MoveNext
					DateOfTx=""
					DaysFromTx=""
					TiterLevel=""
					HBVsagResult=""
					HBVeabResult=""
					HBVeagResult=""
					DNAResult=""
					PCRResult=""
				Loop%>


			<%

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>

					<%
					If not UserRS.EOF then%>
					<input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">
					<%End If
					%>

					</form>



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
