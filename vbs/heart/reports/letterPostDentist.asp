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
						This letter is to inform you that <%=objRS("FirstName")&" "&objRS("LastName")%>
 						has been dentally cleared for listing with the University of Washington transplantation service.  He/she was evaluated by our Hospital Dentistry service and the following stabilization treatment was provided to minimize oral infective risk during the critical peri-operative and post-operative period:
						<br><br>
						<%=objRS("CriticalDentalPlan")%>.
						<br><br>The patient will need the following additional treatment completed (when stable) post-transplant:  
						<br><br><%=objRS("NonCriticalPlan")%>. It is also crucial that regular hygiene appointments are kept. 
						<br><br>
						Considering his/her chronically immunosuppressed state, we can either provide this additional care in our clinic or, if you are comfortable, coordinate the appointments with your office.  Please email us at HospitalDentistry@u.washington.edu to inform us of your preference.  Thank you.

						<br><br>
						Sincerely Yours,
 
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
