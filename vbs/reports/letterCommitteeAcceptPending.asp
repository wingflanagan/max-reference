<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="10" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim objParm1
					Dim objRS1
					Dim objCmd1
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
						<%If objRS("Organ")="Liver" then%>


<form target="report" action="letterCommitteeAcceptPendingPreview.asp?ID=<%=Request.QueryString("ID")%>&REFID=<%=Request.Form("txtRefID")%>" method=post name=frmDisplay >

<%=Date%> 
    
 <br>
 <br>
<br><%=objRS("FirstName")&" "& objRS("LastName")%> 
<br><%=objRS("Address")&" "&objRS("Address2")%> 
<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
<br>
<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>:
<br>
<br>
<textarea rows=15 cols=90 align=left name=txtLetterBody >
Your medical case was presented to the Liver Transplant Committee on ENTER and you have been <b><i>ENTER</i></b> for orthotopic liver transplantation <b>pending</b> completion of the following. Your current MELD score is ENTER. In order to expedite your transplant listing, we request that these items be attended to within the next <b>ENTER</b> days:

- Surgeon's Visit: We would like you to see our Liver Transplant Surgeon to have your leg ulcer evaluated. Please contact Jessie Sutton at (206)598-6658 to schedule this appointment.

- MR-Cholangiogram: We have referred you to the University of Washington GI clinic to have a procedure called a MRCP. The GI clinic will be contacting you to set up an appointment; their phone number is (206)598-4377.
						
- Wound Clinic Records:	Please have your wound clinic FAX to your nurse coordinator, Stephanie Hager RN, clinic records pertaining to your leg ulcer.

</textarea>	
<br>
<br>
Once you have attended to the above-noted issues, your case will be reviewed by the transplant committee.
If you have questions or need assistance with obtaining resources, please
contact your Nurse Coordinator or Social Worker at <%=objRS("Phone")%> or 1-800-826-1121. 

<br>
						
						<br>If you have any concerns or grievances with your transplant program you are always welcome to call the Transplant Team at the 
						UWMC 1-800-826-1121. The United Network for Organ Sharing provides a toll-free patient services line to help transplant candidates, recipients, and family 
						members understand organ allocation practices and transplantation data. You may also call this number to discuss a problem you may be experiencing with your 
						transplant center or the transplantation system in general. The toll-free patient services line number is 1-888-894-6361.
						<br>
						<br>You have the option of multiple listing with UNOS (The United Network of Organ Sharing), which means that you can be listed at more 
						than one transplant center at the same time.You also have the option to transfer your primary waiting time to another 
						transplant center and to transfer your care to a different transplant center without the loss of any accrued waiting time.
						If you would like additional information on these options, please contact a liver transplant coordinator at 800-826-1121.
						<br>
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><b>Liver Transplant Selection Committee
						<br>University of Washington Medical Center
						<br> Liver Transplant Services</b>
						<br>
						<br>CC: UWMC Medical Records (U<%=objRS("HospitalNum")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("ID")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
							
							Do While Not objRS1.EOF%>
								
								<br>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<%if Len(objRS1("Address1"))>0 then response.Write "<br>"&objRS1("Address1")%>
								<%if Len(objRS1("Address2"))>0 then response.Write "<br>"&objRS1("Address2")%>
								<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
								<%
								objRS1.MoveNext


							Loop%>
							<%'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing	%>
						<br>
						<br><input type=submit name=btnSubmit value="Preview" ></form>						
					<%Else%>
						
						<%End If%>
					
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
