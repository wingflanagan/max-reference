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

					Set objRS = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL = "Select * from PatientDemographic Where PatientID =" & Request.QueryString("ID") &" "
					'Open the recordset getting the patient details
					objRS.Open strSQL, oConn, 1, 3

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from Employees Where EmployeeID=" & Request.Form("txtPCC") &" ", Oconn, 1, 3
					%>



						</p>
						<br>
						<br>
						<br>
						<%=Date%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>Please take time to review your plans for surgery at the University of Washington Medical Center.
						<br><font size=+1><b>What is my surgery plan?</b></font>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><b>Appointment:</td>
							<td><b>Date:</td>
							<td><b>Time:</td>
							<td><b>Place:</td>
						</tr>
						<%If Len(Request.Form("txtAppoint1"))>0 then%>
						<tr><td><%=Request.Form("txtAppoint1")%></td>
							<td><%=Request.Form("txtDate1")%></td>
							<td><%=Request.Form("txtTime1")%></td>
							<td><%=Request.Form("txtPlace1")%></td>
						</tr>
						<%END If%>
						<%If Len(Request.Form("txtAppoint2"))>0 then%>
						<tr><td><%=Request.Form("txtAppoint2")%></td>
							<td><%=Request.Form("txtDate2")%></td>
							<td><%=Request.Form("txtTime2")%></td>
							<td><%=Request.Form("txtPlace2")%></td>
						</tr>
						<%END If%>
						<%If Len(Request.Form("txtAppoint3"))>0 then%>
						<tr><td><%=Request.Form("txtAppoint3")%></td>
							<td><%=Request.Form("txtDate3")%></td>
							<td><%=Request.Form("txtTime3")%></td>
							<td><%=Request.Form("txtPlace3")%></td>
						</tr>
						<%END If%>
						<%If Len(Request.Form("txtAppoint4"))>0 then%>
						<tr><td><%=Request.Form("txtAppoint4")%></td>
							<td><%=Request.Form("txtDate4")%></td>
							<td><%=Request.Form("txtTime4")%></td>
							<td><%=Request.Form("txtPlace4")%></td>
						</tr>
						<%END If%>
						<%If Len(Request.Form("txtAppoint5"))>0 then%>
						<tr><td><%=Request.Form("txtAppoint5")%></td>
							<td><%=Request.Form("txtDate5")%></td>
							<td><%=Request.Form("txtTime5")%></td>
							<td><%=Request.Form("txtPlace5")%></td>
						</tr>
						<%END If%>
						<%If Len(Request.Form("txtAppoint6"))>0 then%>
						<tr><td><%=Request.Form("txtAppoint6")%></td>
							<td><%=Request.Form("txtDate6")%></td>
							<td><%=Request.Form("txtTime6")%></td>
							<td><%=Request.Form("txtPlace6")%></td>
						</tr>
						<%END If%>
						<%If Len(Request.Form("txtAppoint7"))>0 then%>
						<tr><td><%=Request.Form("txtAppoint7")%></td>
							<td><%=Request.Form("txtDate7")%></td>
							<td><%=Request.Form("txtTime7")%></td>
							<td><%=Request.Form("txtPlace7")%></td>
						</tr>
						<%END If%>
						</table>
						<br><font size=+1><b>How long will I be in the hospital?</b></font>
						<br><%=Request.Form("txtLOS")%>.
						<br>
						<br><font size=+1><b>Can I eat and drink?</b></font>
						<br>Unless you are told otherwise, have nothing to eat or drink after midnight before your surgery.
						<br>
						<br><font size=+1><b>When do I come in for surgery?</b></font>
						<br>The Pre-Surgery Clinic staff will call you the day before your surgery to tell you when to come to the hospital
						and where to report. If you do not have a way to receive this information, please call the Pre-Surgery clinic at 206-598-5053
						no earlier than 1:00PM the day before your surgery.
						<br>
						<br><font size=+1><b>What do I need to arrange for after my hospitalization?</b></font>
						<br>- Cash, check, or charge card to pay for discharge medications.
						<br>- A ride home from the hospital.
						<br>- Someone to help care for you at home.
						<br>- Someone to help you with chores - grocery shopping, meals, pet care, and errands.
						<br>- Someone to help care for children or any other person you provide care for.
						<br>
						<br><font size=+1><b>Insurance questions?</b></font>
						<br>If you have questions about authorization, or if your medical insurance has recently changed, please contact
						the Patient Care Coordinator at <%=objRS1("Phone")%>.
						<br>
						<br><font size=+1><b>Any further questions or concerns?</b></font>
						<br>Please contact the Patient Care Coordinator at <%=objRS1("Phone")%>, or toll free at (800) 669-8962.
						<br>
						<br>
						<br><%=objRS1("EmployFName")&" "& objRS1("EmployLName")%>
						<br><%=objRS1("Title")%>
						<br>UWMC Transplant Services



				<%

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
