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

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterDental"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDDental"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("DID")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute


' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					%>
						</p>
						<br>
						<br><br><br>
						<%=Date%>
						<br>
						<br><%=objRS("Fname")&" "&objRS("Lname")&" "&objRS("Prefixe")&" "&objRS("Prefixe2")%>
						<%if Len(objRS("Address1"))>0 then response.write "<br>"&objRS("Address1")%>
						<%if Len(objRS("Address2"))>0 then response.write "<br>"&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&" "&objRS("Zip")%>
						<br>
						<br>Re: <%=objRS("LastName")%>, <%=objRS("FirstName")%>
						<br>U#<%=objRS("HospitalNum")%>
						<br>
						<br>
						<br>
						<br><% if Len(objRS("CorrespondingDentist"))>0 then%>
						Dear Dr. <%=objRS("LName")%>, 
						<%Else%>
						To Whom It May Concern:
						<%end If%>
						<br><br>
						Your patient, <%=objRS("FirstName")&" "&objRS("LastName")%>,
 						is being evaluated for an organ transplant at the University of Washington Medical Center.  As part of the standard transplant clearance protocol, our Hospital Dentistry service provides a comprehensive dental examination.  Our goal is to ensure this patient’s risk for infection is minimized during the critical perioperative period and long-term immunosuppression. 
						<br><br>
						We recognize your role as his/her dentist and invite you to be involved in this process.  We have found the easiest way to correspond is via Email.  Please send your contact information to HospitalDentistry@u.washington.edu and we will be in touch to discuss our findings and recommendations.
						<br><br>
						If any therapeutic interventions are deemed necessary, they will need to be provided as soon as possible to expedite the transplant clearance listing.  Given the severity of pre-transplant patients’ medical conditions, it is often advisable or necessary to provide this care in our hospital setting to maximize patient safety.  We will discuss these logistics when we contact you.
						<br><br>
						Thank you.  We look forward to hearing from you. 

						<br>
						<br>

					<img src="signatures.gif">

					
						<br>
						Bart Johnson, DDS, MS and Amy Winston, DDS
						<br>UW Hospital Dentistry Service




				<%	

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
