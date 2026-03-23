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
					objCmd3.CommandText = "LetterDonated"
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
						<br>
						<br>
					<%If objRS("Organ")="Kidney" then%>
						<%=Date%>
						<br>

					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from qPCP where PatientID=" &Request.QueryString("ID")&" ", Oconn, 1, 3
					If objRS1.EOF then response.write "<br>No PCP is selected in the Referring Providers screen"
					%>
						<br>
						<br>Dr. <%=objRS1("FName")&" "& objRS1("LName")%>
						<br><%=objRS1("Address1")&" "&objRS1("Address2")%>
						<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
						<br>
						<br>RE: <%=objRS("FirstName")&" "& objRS("LastName")&" DOB: "&objRS("DOB")%>
						<br>
						<br>Dear Dr. <%=objRS1("LName")%>,
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%> has undergone voluntary donor nephrectomy at the University of Washington Medical Center. Enclosed please find copies of the clinic dictations, operative report and discharge summary with pertinent labs and test performed at
						UWMC for your patient's medical record. At this time, we are releasing <%=objRS("FirstName")&" "& objRS("LastName")%> to you as primary care physician of record and have asked them to return to your care.
						<br>
						<br>Guidelines for post-op care include no heavy lifting or straining for six to eight weeks. Although for those donors who have had a laparoscopic nephrectomy, they can return to work and routine activities sooner than those who have had an open nephrectomy.
						<br>
						<br>Kidney donors do not have any major long-term resrictions in their daily activity except for contact sports such as boxing or martial arts. For women who have donated and are contemplating having a child, there should be no extra risk to them or their baby.
						<br>
						<br>We recommend that kidney donors follow a "prudent" diet in that they avoid high protein, high salt and high fat diets.
						We recommend that kidney donors have regular blood pressure evaluations along with laboratory tests (i.e. serum creatinine, 24-hour creatinine clearance and protein excretion) at least annually.
						<br>
						<br>We would like to have follow-up reports at 6 months and annually on our donors. We would appreciate copies of your clinic notes and any recent lab results. We would certainly like to know of any medical events or complications, especially kidney donation related, as soon as possible.
						<br>
						<br>Please feel free to fax copies of your medical notes and test results to (206)598-8416 or you may mail copies to:
						<br><center> Living Donor Program - Box 356174
						<br>University of Washington Medical Center
						<br>1959 NE Pacific Street
						<br>Seattle, WA 98195-6174</center>

						<br>
						<br>The long-term follow-up of kidney donors has shown no difference in their general health and length of life than that of the general population. Kidney donors should not have trouble obtaining health or other insurance. If their should encounter difficulty, please have them contact our program
						so that a letter may be sent to the agency in question.
						<br>
						<br>For your information, two articles, one on laparoscopic donor nephrectomies and the other on long term outcomes of living related donors, are enclosed. We appreciate your help with doing follow up of our living kidney donor.
						If you have any questions, please do not hesitate to contact us.
						<br>
						<br>Very sincerely yours,
						<br>
						<br>
						<br>
						<br><%=objRS("SurgeonInCharge")%>
						<br>Division of Transplantation
						<br>University of Washington
						<br>


				<%	End If
		End If

				'Close and dereference database objects
					objRS1.Close
					Set objRS1 = Nothing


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
