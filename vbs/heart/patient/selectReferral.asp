<%Option Explicit%>
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">


		<% 'Declare variables needed
					Dim strInsert
					Dim oConn
					dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objParm1
					Dim objParm2
					Dim objRS2
					Dim objConn
					Dim objRS
					Dim objRS3
					Dim objRS1
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim strValues
					Dim strSQL
					Dim strSQL2
					Dim strSQL3
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim maxnum2
					Dim MRN

	Function newstr(str)
		newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
	End Function		%>

<%Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
	'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("HeartFullAccess")


	If Len(Request.Form("Action")) = 0 Then
' *******************************************************************************************************
' * Step1: Display the initial contact of a selected patient from initialContact.asp
' *******************************************************************************************************
					%>

				<%
					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					'strSQL = "Select * from qHeartLookInitial Where ReferralID =" & Request.QueryString ("Referral") &" "
					strSQL = "Select d.*,w.*,er.EmployFName,er.EmployLName,NurseFName=en.EmployFName,NurseLName=en.EmployLName,a.*,ph.FName,ph.LName"&_
					" FROM PatientDemographic d"&_
					",WorkupHeart w"&_
					" LEFT JOIN HeartEmployees er ON w.EmployeeID = er.EmployeeID"&_
					" LEFT JOIN HeartEmployees en ON w.NurseCoordID = en.EmployeeID"&_
					" LEFT JOIN HeartAttendings a ON w.SurgeonUPIN = a.UPIN"&_
					" LEFT JOIN Physicians ph ON w.ProviderCalling = ph.PhysicianID"&_
					" Where d.PatientID =" & Request.QueryString ("ID") &_
					" AND d.PatientID = w.PatientID"&_
					" AND w.ReferralID =" & Request.QueryString ("Referral")

					'Open the recordset getting the patient details
					objRS.Open strSQL, Oconn, 1, 3%>
				<tr>

				<td valign="top" width="597">

					<p>



					<!-- #include file="initialDisplay.inc" -->

					<%
					If FullAccess then%>
					<form action="updateContact.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")%>'>
					<input type="hidden" name="Referral" value='<%=Request.QueryString ("Referral")%>'>
					<input type=submit name=btnSubmit value="Update info">
					</form>
					<%End If%>
					<%'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

' *******************************************************************************************************
' * Step2: Display the updated InitialContact of a selected patient from updateContact.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Update" Then

		'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					'strSQL2 = "Select * from qHeartLookInitial Where ReferralID =" & Request.QueryString("Referral") &" "
					strSQL2 = "Select d.*,w.*,er.EmployFName,er.EmployLName,NurseFName=en.EmployFName,NurseLName=en.EmployLName,a.*,ph.FName,ph.LName"&_
					" FROM PatientDemographic d"&_
					",WorkupHeart w"&_
					" LEFT JOIN HeartEmployees er ON w.EmployeeID = er.EmployeeID"&_
					" LEFT JOIN HeartEmployees en ON w.NurseCoordID = en.EmployeeID"&_
					" LEFT JOIN HeartAttendings a ON w.SurgeonUPIN = a.UPIN"&_
					" LEFT JOIN Physicians ph ON w.ProviderCalling = ph.PhysicianID"&_
					" Where d.PatientID =" & Request.QueryString ("ID") &_
					" AND d.PatientID = w.PatientID"&_
					" AND w.ReferralID =" & Request.QueryString ("Referral")
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3
					%>
				<tr>

				<td valign="top" width="597">

					<p>
				<%
				If Len(Request.Form("txtRefDate"))=0 or Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum"))=0 or Len(Request.Form("txtDOBNum"))=0 or Len(Request.Form("txtType"))=0 or Len(Request.Form("txtOrgan"))=0 Then
				Response.Write "<p>You must enter "
					If Len(Request.Form("txtRefDate"))=0 then response.write"a Referral Date, "
					If Len(Request.Form("txtLName"))=0 then response.write"a Last Name, "
					If Len(Request.Form("txtFName"))=0 then response.write"a First Name, "
					If Len(Request.Form("txtHospitalNum"))=0 then response.write"a Hospital number if existing, "
					If Len(Request.Form("txtDOBNum"))=0 then response.write"a Birth Date, "
					If Len(Request.Form("txtType"))=0 then response.write"a Patient Type, "
					If Len(Request.Form("txtOrgan"))=0 then response.write"an Organ, "
				Response.Write "<BR> Click Back</p>"
				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientType = '" &Cstr(Request.Form("txtType")) & "'"
					strSQL = strSQL & ", HeartPatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing



					'Start building the SQL string
					strSQL = "UPDATE WorkupHeart SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtRefDate"))=0 Then
						strSQL = strSQL & "ReferralDate = Null"
					Else strSQL = strSQL & "ReferralDate = '" &Cstr(Request.Form("txtRefDate")) & "' "
					End If
					strSQL = strSQL & ", Via = '" &Cstr(Request.Form("txtVia")) & "'"
					If Len(Request.Form("cboEmployeeID"))=0 Then
						strSQL = strSQL & ", EmployeeID = Null "
					Else strSQL = strSQL & ", EmployeeID = " &Cstr(Request.Form("cboEmployeeID")) & " "
					End If
					If Len(Request.Form("cboNurseID"))=0 Then
						strSQL = strSQL & ", NurseCoordID = Null "
					Else strSQL = strSQL & ", NurseCoordID = " &Cstr(Request.Form("cboNurseID")) & " "
					End If
					If Len(Request.Form("cboProviderID"))=0 Then
						strSQL = strSQL & ", ProviderCalling = Null "
					Else strSQL = strSQL & ", ProviderCalling = " &Cstr(Request.Form("cboProviderID")) & " "
					End If
					If Len(Request.Form("txtVerifyInsByDate"))=0 Then
						strSQL = strSQL & ", VerifyInsByDate = Null"
						strSQL = strSQL & ", ClearanceAskedDate = Null"
					Else
					strSQL = strSQL & ", VerifyInsByDate = '" &Cstr(Request.Form("txtVerifyInsByDate")) & "' "
						If (Len(objRS("ClearanceAskedDate"))=0 or ISNull(objRS("ClearanceAskedDate")) ) and IsNull(objRS("VerifyInsByDate"))  then
						strSQL = strSQL & ", ClearanceAskedDate = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
						End If
					End If
					strSQL = strSQL & ", DirectRef = '" &Cstr(Request.Form("txtRefDirected"))&"' "
					strSQL = strSQL & ", SurgeonUPIN = '" &Cstr(Request.Form("cboUPIN")) & "'"
					strSQL = strSQL & ", Organ = '" &Cstr(Request.Form("txtOrgan")) & "'"
					strSQL = strSQL & ", ReferralReason = '" &Cstr(newstr(Request.Form("txtReason"))) & "'"
					strSQL = strSQL & ", ReferralType = '" &Cstr(newstr(Request.Form("refType"))) & "'"
					strSQL = strSQL & ", Comments = '" &Cstr(newstr(Request.Form("txtComments"))) & "'"
					strSQL = strSQL & ", InsComments = '" &Cstr(newstr(Request.Form("txtInsComments"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where ReferralID ="& Request.QueryString("Referral")&" "

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing

					If Len(Request.Form("cboProviderID"))>0 Then
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL2 = "Select * from Providers Where PatientID =" & Request.QueryString("ID") &" and  PhysicianID =" & Request.Form("cboProviderID") &" "
						'Open the recordset getting the patient details
						objRS3.Open strSQL2, objConn, 1, 3

						If objRS3.EOF Then

							'Start building the SQL string
							strInsert = "Insert into Providers ( PatientID, PhysicianID, Referring"
							strValues = "Values (" &CStr(Request.QueryString("ID"))& "," &CStr(Request.Form("cboProviderID"))&", 1 "
							'Add the value if present

							'Create the command object
							Set objCmd1 = Server.CreateObject("ADODB.Command")

							'Set the command object properties
							Set objCmd1.ActiveConnection = objConn
							objCmd1.CommandText = strInsert &") "& strValues &")"
							objCmd1.CommandType = adCmdText

							'Execute the command
							objCmd1.Execute

							'Close and dereference database objects
							Set objCmd1 = Nothing
						End If
						objRS3.Close
						Set objRS3 = Nothing
					End If

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = objConn
					objCmd3.CommandText = "qInsurance"
					objCmd3.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd3.Parameters.Append objParm1

					objParm2.Name = "Order"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = 1
					objCmd3.Parameters.Append objParm2

					Set objRS2 = objCmd3.Execute

				If objRS2.EOF and (Len(Request.Form("txtInsType"))>0 ) Then

					'Start building the SQL string
					strInsert = "Insert into Insurance (PatientID, OrderNum"
					strValues = "Values (" &Request.QueryString("ID")& ", 1 "

						strInsert = strInsert & ", Type"
						strValues = strValues &", '"& Cstr(Request.Form("txtInsType")) & "' "

						If Len(Request.Form("txtSubName"))>0 Then
						strInsert = strInsert & ", SubName"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubName")) & "' "
						End If
						If Len(Request.Form("txtSubEmployer"))>0 Then
						strInsert = strInsert & ", SubEmployer"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubEmployer")) & "' "
						End If
						If Len(Request.Form("txtSubRelation"))>0 Then
						strInsert = strInsert & ", Relationship"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubRelation")) & "' "
						End If

						If Len(Request.Form("txtSubSSN"))>0 Then
						strInsert = strInsert & ", SubSSN"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubSSN")) & "' "
						End If



					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = objConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

				End If
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm1 = Nothing
					Set objParm2 = Nothing
					Set objCmd3 = Nothing
					objRS.requery
					%>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>heart/default.aspx?tab=ref&MRN=U<%=Replace(Request.Form("txtHospitalNum"),"#","")%>&page=vbs/heart/patient/initialContact.asp&ID=<%=Request.QueryString("ID")%>';
					</script>
					<!-- #include file="initialDisplay.inc" -->
					<form action="updateContact.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=Request.QueryString("ID")%>'>
					<input type="hidden" name="Referral" value='<%=Request.QueryString("Referral")%>'>
					<input type=submit name=btnSubmit value="Update info">
					</form>
					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

					objConn.Close
					Set objConn = Nothing
			End If
' *******************************************************************************************************
' * Step3: Display the new referral of the patient from addReferral.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "Add" Then


					'Set required variables
					adCmdText = 1
					MRN = CStr(Request.Form("txtHospitalNum1"))&"-"&CStr(Request.Form("txtHospitalNum2"))&"-"&CStr(Request.Form("txtHospitalNum3"))&"-"&CStr(Request.Form("txtHospitalNum4"))

					'Start building the SQL string
					strInsert = "Insert into PatientDemographic (LastName, FirstName, HeartPatient, PatientType, HospitalNum"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtLName"))) & _
								"','" &CStr(Request.Form("txtFName") )&_
								"','1','" &CStr(Request.Form("txtType") )&_
								"','" & MRN & "'"

					'Add the value if present
					If Len(Request.Form("txtMName"))>0 Then
					strInsert = strInsert & ", MiddleName"
					strValues = strValues &", '"& Cstr(Request.Form("txtMName")) & "'"
					End If

					If Len(Request.Form("txtPatientStatus"))>0 Then
					strInsert = strInsert & ", HeartPatientStatus"
					strValues = strValues &", '"& Cstr(Request.Form("txtPatientStatus")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtDOBNum"))>0 Then
					strInsert = strInsert & ", DOB"
					strValues = strValues &", '"& Cstr(Request.Form("txtDOBNum")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtHPhone"))>0 Then
					strInsert = strInsert & ", HomePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtHPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtemail"))>0 Then
					strInsert = strInsert & ", email"
					strValues = strValues &", '"& Cstr(Request.Form("txtemail")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtWPhone"))>0 Then
					strInsert = strInsert & ", WorkPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtWPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPager"))>0 Then
					strInsert = strInsert & ", Pager"
					strValues = strValues &", '"& Cstr(Request.Form("txtPager")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtFax"))>0 Then
					strInsert = strInsert & ", Fax"
					strValues = strValues &", '"& Cstr(Request.Form("txtFax")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtCellPhone"))>0 Then
					strInsert = strInsert & ", CellPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtCellPhone")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtLaboratory"))>0 Then
					strInsert = strInsert & ", Laboratory"
					strValues = strValues &", '"& Cstr(Request.Form("txtLaboratory")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtPharmacy"))>0 Then
					strInsert = strInsert & ", Pharmacy"
					strValues = strValues &", '"& Cstr(Request.Form("txtPharmacy")) & "'"
					End If


					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(PatientID) AS maxnum FROM PatientDemographic"
					Set objRS1 = objConn.Execute(strSQL)
					maxnum = objRS1("maxnum").Value


					'Close and dereference database objects
					Set objCmd = Nothing

					'Set required variables
					adCmdText = 1

					'Start building the SQL string

					If Request.Form("txtType")="Outside Tx" Then
					strInsert = "Insert into WorkupHeart (PatientID, Status"
					strValues = "Values ("&maxnum&", 'Transplanted'"
					else
					strInsert = "Insert into WorkupHeart (PatientID, Status"
					strValues = "Values ("&maxnum&", 'In Workup'"
					end if


					'Add the value if present
					If Len(Request.Form("txtRefDate"))>0 Then
					strInsert = strInsert & ", ReferralDate"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDate")) & "' "
					End If
					If Len(Request.Form("txtVerifyInsByDate"))>0 Then
					strInsert = strInsert & ", VerifyInsByDate "
					strValues = strValues &",  '" &Cstr(Request.Form("txtVerifyInsByDate")) & "' "
					strInsert = strInsert & ",  ClearanceAskedDate "
					strValues = strValues &",  '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					'Add the value if present
					If Len(Request.Form("txtVia"))>0 Then
					strInsert = strInsert & ", Via"
					strValues = strValues &", '"& Cstr(Request.Form("txtVia")) & "'"
					End If



					'Add the value if present
					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", "& Cstr(Request.Form("cboEmployeeID")) & ""
					End If

					If Len(Request.Form("cboProviderID"))>0 Then
					strInsert = strInsert & ", ProviderCalling"
					strValues = strValues &", "& Cstr(Request.Form("cboProviderID")) & ""
					End If

					If Len(Request.Form("cboNurseID"))>0 Then
					strInsert = strInsert & ", NurseCoordID"
					strValues = strValues &", "& Cstr(Request.Form("cboNurseID")) & ""
					End If

					'Add the value if present
					If Len(Request.Form("txtRefDirected"))>0 Then
					strInsert = strInsert & ", DirectRef"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDirected")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("cboUPIN"))>0 Then
					strInsert = strInsert & ", SurgeonUPIN"
					strValues = strValues &", '"& Cstr(Request.Form("cboUPIN")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtOrgan"))>0 Then
					strInsert = strInsert & ", Organ"
					strValues = strValues &", '"& Cstr(Request.Form("txtOrgan")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtReason"))>0 Then
					strInsert = strInsert & ", ReferralReason"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtReason"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("refType")) > 0 Then
						strInsert = strInsert & ", ReferralType"
						strValues = strValues & ",'" & Request.Form("refType") & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtInsComments"))>0 Then
					strInsert = strInsert & ", InsComments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtInsComments"))) & "'"
					End If

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute


					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(ReferralID) AS maxnum FROM WorkupHeart"
					Set objRS3 = objConn.Execute(strSQL)
					maxnum2 = objRS3("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing


					If Len(Request.Form("cboProviderID"))>0 Then
						'Start building the SQL string
						strInsert = "Insert into Providers (PatientID, PhysicianID, Referring"
						strValues = "Values (" &maxnum & "," &CStr(Request.Form("cboProviderID"))&", 1 "
						'Add the value if present

						'Create the command object
						Set objCmd1 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd1.ActiveConnection = objConn
						objCmd1.CommandText = strInsert &") "& strValues &")"
						objCmd1.CommandType = adCmdText

						'Execute the command
						objCmd1.Execute

						'Close and dereference database objects
						Set objCmd1 = Nothing

					End If

					If Len(Request.Form("txtInsType"))>0 or Len(Request.Form("txtInsName"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Insurance (PatientID, OrderNum"
					strValues = "Values (" &maxnum & ", 1 "
					'Add the value if present
					If Len(Request.Form("txtInsType"))>0 Then
						strInsert = strInsert & ", Type"
						strValues = strValues &", '"& Cstr(Request.Form("txtInsType")) & "' "

					Else
						strInsert = strInsert & ", Type"
						strValues = strValues &", '"&"Private Insurance"& "' "
					End IF

						If Len(Request.Form("txtInsName"))>0 Then
						strInsert = strInsert & ", GroupName"
						strValues = strValues &", '"& Cstr(Request.Form("txtInsName")) & "' "
						End If

					If Len(Request.Form("txtSubName"))>0 Then
						strInsert = strInsert & ", SubName"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubName")) & "' "
						End If
						If Len(Request.Form("txtSubEmployer"))>0 Then
						strInsert = strInsert & ", SubEmployer"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubEmployer")) & "' "
						End If
						If Len(Request.Form("txtSubRelation"))>0 Then
						strInsert = strInsert & ", Relationship"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubRelation")) & "' "
						End If
						If Len(Request.Form("txtInsType"))>0 then
						If Request.Form("txtInsType")="Medicare" or Request.Form("txtInsType") = "Public Insurance - Medicare FFS" or Request.Form("txtInsType") = "Medicare Fee For Service" or Request.Form("txtInsType") = "Public Insurance - Medicare & Choice" or Request.Form("txtInsType") = "Medicare & Choice" Then
							If Len(Request.Form("txtGroup"))>0 Then
							strInsert = strInsert & ", MedicareNum"
							strValues = strValues &", '"& Cstr(Request.Form("txtGroup")) & "' "
							End If
						Else
							If Len(Request.Form("txtGroup"))>0 Then
							strInsert = strInsert & ", GroupID"
							strValues = strValues &", '"& Cstr(Request.Form("txtGroup")) & "' "
							End If
						ENd If
						End If
						If Len(Request.Form("txtPolicy"))>0 Then
						strInsert = strInsert & ", PolicyID"
						strValues = strValues &", '"& Cstr(Request.Form("txtPolicy")) & "' "
						End If
						If Len(Request.Form("txtSubSSN"))>0 Then
						strInsert = strInsert & ", SubSSN"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubSSN")) & "' "
						End If

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = objConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
					End If



					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qHeartLookInitial Where PatientID =" & maxnum &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3

				%>
				<tr>
				<td valign="top" width="597">
					<p>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>heart/default.aspx?tab=ref&MRN=U<%=Replace(MRN,"#","")%>&page=vbs/heart/patient/initialContact.asp&ID=<%=maxnum%>';
					</script>
					<!-- #include file="initialDisplay.inc" -->
					<form action="updateContact.asp?ID=<%=maxnum%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=maxnum%>'>
					<input type="hidden" name="Referral" value='<%=maxnum2%>'>
					<input type=submit name=btnSubmit value="Update info">
					</form>
					<%
					'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing

' *******************************************************************************************************
' * Step3: Display the new referral of the patient from addReferral.asp
' *******************************************************************************************************
		ElseIf Request.Form("Action") = "AddReferral" Then
					%>

				<%
				If Len(Request.Form("txtRefDate"))=0 or Len(Request.Form("txtLName"))=0 or Len(Request.Form("txtFName"))=0 or Len(Request.Form("txtHospitalNum"))=0 or Len(Request.Form("txtDOBNum"))=0 or Len(Request.Form("txtType"))=0 or Len(Request.Form("txtOrgan"))=0 Then
				%>
				<tr>

				<td valign="top" width="597">

				<%	Response.Write "<p>You must enter "
					If Len(Request.Form("txtRefDate"))=0 then response.write"a Referral Date, "
					If Len(Request.Form("txtLName"))=0 then response.write"a Last Name, "
					If Len(Request.Form("txtFName"))=0 then response.write"a First Name, "
					If Len(Request.Form("txtHospitalNum"))=0 then response.write"a Hospital number if existing, "
					If Len(Request.Form("txtDOBNum"))=0 then response.write"a Birth Date, "
					If Len(Request.Form("txtType"))=0 then response.write"a Patient Type, "
					If Len(Request.Form("txtOrgan"))=0 then response.write"an Organ, "
				Response.Write "<BR> Click Back</p>"

				Else
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					strSQL = strSQL & "PatientType = '" &Cstr(Request.Form("txtType")) & "'"
					strSQL = strSQL & ", HeartPatientStatus = '" &Cstr(Request.Form("txtPatientStatus")) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where PatientID ="& Request.QueryString("ID")&" "

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing


					'Start building the SQL string
					strInsert = "Insert into WorkupHeart (PatientID, ReferralDate, Status"
					strValues = "Values ("& Request.QueryString("ID")&", '" &CStr(Request.Form("txtRefDate") )& "', 'In Workup'"

					'Add the value if present
					If Len(Request.Form("txtVia"))>0 Then
					strInsert = strInsert & ", Via"
					strValues = strValues &", '"& Cstr(Request.Form("txtVia")) & "'"
					End If

					'Add the value if present

					If Len(Request.Form("txtVerifyInsByDate"))>0 Then
					strInsert = strInsert & ", VerifyInsByDate "
					strValues = strValues &",  '" &Cstr(Request.Form("txtVerifyInsByDate")) & "' "
					strInsert = strInsert & ",  ClearanceAskedDate "
					strValues = strValues &",  '"& Cstr(UserRS("UserName"))&" "&Date&"'"
					End If

					'Add the value if present
					If Len(Request.Form("cboEmployeeID"))>0 Then
					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", "& Cstr(Request.Form("cboEmployeeID")) & ""
					End If

					If Len(Request.Form("cboNurseID"))>0 Then
					strInsert = strInsert & ", NurseCoordID"
					strValues = strValues &", "& Cstr(Request.Form("cboNurseID")) & ""
					End If

					If Len(Request.Form("cboProviderID"))>0 Then
					strInsert = strInsert & ", ProviderCalling"
					strValues = strValues &", "& Cstr(Request.Form("cboProviderID")) & ""
					End If

					'Add the value if present
					If Len(Request.Form("txtRefDirected"))>0 Then
					strInsert = strInsert & ", DirectRef"
					strValues = strValues &", '"& Cstr(Request.Form("txtRefDirected")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("cboUPIN"))>0 Then
					strInsert = strInsert & ", SurgeonUPIN"
					strValues = strValues &", '"& Cstr(Request.Form("cboUPIN")) & "'"
					End If


					'Add the value if present
					If Len(Request.Form("txtOrgan"))>0 Then
					strInsert = strInsert & ", Organ"
					strValues = strValues &", '"& Cstr(Request.Form("txtOrgan")) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtReason"))>0 Then
					strInsert = strInsert & ", ReferralReason"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtReason"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("refType")) > 0 Then
						strInsert = strInsert & ", ReferralType"
						strValues = strValues & ",'" & Request.Form("refType") & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtComments"))>0 Then
					strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
					End If

					'Add the value if present
					If Len(Request.Form("txtInsComments"))>0 Then
					strInsert = strInsert & ", InsComments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtInsComments"))) & "'"
					End If

					'Create and open the database object
					Set objConn = Server.CreateObject("ADODB.Connection")
					objConn.open Session("conn_max")

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = objConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(ReferralID) AS maxnum FROM WorkupHeart"
					Set objRS3 = objConn.Execute(strSQL)
					maxnum2 = objRS3("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing

					If Len(Request.Form("cboProviderID"))>0 Then
						Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL2 = "Select * from Providers Where PatientID =" & Request.Form("ID") &" and  PhysicianID =" & Request.Form("cboProviderID") &" "
						'Open the recordset getting the patient details
						objRS.Open strSQL2, objConn, 1, 3

						If objRS.EOF Then

						'Start building the SQL string
						strInsert = "Insert into Providers (PatientID, PhysicianID, Referring"
						strValues = "Values (" &CStr(Request.Form("ID"))& "," &CStr(Request.Form("cboProviderID"))&", 1 "
						'Add the value if present

						'Create the command object
						Set objCmd1 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd1.ActiveConnection = objConn
						objCmd1.CommandText = strInsert &") "& strValues &")"
						objCmd1.CommandType = adCmdText

						'Execute the command
						objCmd1.Execute

						'Close and dereference database objects
						Set objCmd1 = Nothing
						End If

						objRS.Close
						Set objRS = Nothing

					End If

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = objConn
					objCmd3.CommandText = "qInsurance"
					objCmd3.CommandType = adCmdStoredProc

					objParm1.Name = "ID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("ID")
					objCmd3.Parameters.Append objParm1

					objParm2.Name = "Order"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = 1
					objCmd3.Parameters.Append objParm2

					Set objRS2 = objCmd3.Execute

				If objRS2.EOF and (Len(Request.Form("txtInsType"))>0  ) Then

					'Start building the SQL string
					strInsert = "Insert into Insurance (PatientID, OrderNum"
					strValues = "Values (" &Request.QueryString("ID")& ", 1 "

						strInsert = strInsert & ", Type"
						strValues = strValues &", '"& Cstr(Request.Form("txtInsType")) & "' "

						If Len(Request.Form("txtInsName"))>0 Then
						strInsert = strInsert & ", GroupName"
						strValues = strValues &", '"& Cstr(Request.Form("txtInsName")) & "' "
						End If

					If Len(Request.Form("txtSubName"))>0 Then
						strInsert = strInsert & ", SubName"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubName")) & "' "
						End If
						If Len(Request.Form("txtSubEmployer"))>0 Then
						strInsert = strInsert & ", SubEmployer"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubEmployer")) & "' "
						End If
						If Len(Request.Form("txtSubRelation"))>0 Then
						strInsert = strInsert & ", Relationship"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubRelation")) & "' "
						End If

						If Request.Form("txtInsType")="Medicare" or Request.Form("txtInsType") = "Public Insurance - Medicare FFS" or Request.Form("txtInsType") = "Medicare Fee For Service" or Request.Form("txtInsType") = "Public Insurance - Medicare & Choice" or Request.Form("txtInsType") = "Medicare & Choice" Then
							If Len(Request.Form("txtGroup"))>0 Then
							strInsert = strInsert & ", MedicareNum"
							strValues = strValues &", '"& Cstr(Request.Form("txtGroup")) & "' "
							End If
						Else
							If Len(Request.Form("txtGroup"))>0 Then
							strInsert = strInsert & ", GroupID"
							strValues = strValues &", '"& Cstr(Request.Form("txtGroup")) & "' "
							End If
						End If

						If Len(Request.Form("txtPolicy"))>0 Then
						strInsert = strInsert & ", PolicyID"
						strValues = strValues &", '"& Cstr(Request.Form("txtPolicy")) & "' "
						End If
						If Len(Request.Form("txtSubSSN"))>0 Then
						strInsert = strInsert & ", SubSSN"
						strValues = strValues &", '"& Cstr(Request.Form("txtSubSSN")) & "' "
						End If

					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = objConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing
				End If
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm1 = Nothing
					Set objParm2 = Nothing
					Set objCmd3 = Nothing


					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL2 = "Select * from qHeartLookInitial Where ReferralID =" & maxnum2 &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL2, objConn, 1, 3
				%>
				<tr>
				<td valign="top" width="597">
					<p>
					<script language=javascript>
					  top.location.href='<%=Session("max2Url")%>heart/default.aspx?tab=ref&MRN=U<%=Replace(Request.Form("txtHospitalNum"),"#","")%>&page=vbs/heart/patient/initialContact.asp&ID=<%=Request.Form("ID")%>';
					</script>
					<!-- #include file="initialDisplay.inc" -->
					<form action="updateContact.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="Action" value="Update">
					<input type="hidden" name="ID" value='<%=Request.QueryString("ID")%>'>
					<input type="hidden" name="Referral" value='<%=maxnum2%>'>
					<input type=submit name=btnSubmit value="Update info">
					</form>
					<%
					'Close and dereference database objects

					objRS3.Close
					Set objRS3 = Nothing
					objRS.Close
					Set objRS = Nothing
					objConn.Close
					Set objConn = Nothing
			End If


			End If
				UserRS.Close
					Set UserRS=Nothing
					oConn.Close
					Set oConn = Nothing
					%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

