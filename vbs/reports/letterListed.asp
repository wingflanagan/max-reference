<%Option Explicit%>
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
					Dim objRS1
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("txtRefID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
						<br>
						<br>
						<%=Date%>
						<br>
						<br>
						<br>Dr. <%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%>
						<%If Len(objRS("ReferrerAgency"))>0 then response.write"<br>"&objRS("ReferrerAgency")%>
						<br><%=objRS("ReferrerAddress")%>
						<br><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%>
						<br>
						<br>Re: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>
						<br>Dear Dr. <%=objRS("ReferrerLName")%>,
						<br>

						<br>I am writing to inform you that your patient, <%=objRS("FirstName")&" "& objRS("LastName")%>, has been placed on the
						active waiting list for <%=objRS("Organ")%> Transplantation. We will perform the operation as soon as a suitable donor organ
						is located.
						<br>
						<br>Please notify us if <%=objRS("FirstName")&" "& objRS("LastName")%> should be admitted to the hospital for any reason.
						Also, please fax any ongoing clinic notes and/or lab results to <%=objRS("EmployFName")&" "& objRS("EmployLName")%> at <%=objRS("Fax")%>.
						<br>
						<br>Thank you for you allowing us to participate in the care of your patient. Please do not hesitate to contact us if you have
						any questions or concerns.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br>Clinical Transplant Coordinator
						<br>
						<br>
						<br>
						<br>
						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * From qPCP Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3%>
						<%If not objRS1.EOF then%>
							<%If objRS1("PhysicianID")<>objRS("ReferrerID") then%>

						<br>cc: Dr. <%=objRS1("FName")&" "& objRS1("LName")%> (Primary Care Physician)
						<br><%=objRS1("Address1")&" "&objRS1("Address2")%>
						<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS("Zip")%>

						<%end If
							End If%>

						<%'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>
				<%	End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
