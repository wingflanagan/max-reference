<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objCmd1
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
<%Set objRS = Server.CreateObject("ADODB.Recordset")
	strOpen = "Select * from PatientDemographic"
		strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&"  "
	
	objRS.Open strOpen , Oconn, 1, 3
	
				
		
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select * from FUVisits Where PatientID="&Request.QueryString("ID")&" Order by VisitDate desc", Oconn, 1, 3
	%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<br>
						<%=FormatDateTime(Date,1)%>
						<br>
						
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br><b>Re: Courtesy Reminder for Annual Post-Liver Transplant Follow-Up</b>
						<br>
						
						<br>Your records indicate that you are due for the following post-liver transplant follow-up appointments.
						<br />
						<br />You are a Kaiser Permanente patient therefore your tests checked below will be completed through Kaiser Permanente.
						 
						 <br />
						 <table>
						<tr><td><input type=checkbox></td>
							<td>Chest x-ray</td>
						</tr>
						
						<tr><td><input type=checkbox ID="Checkbox1" NAME="Checkbox2"></td>
							<td>Abdominal CT or MRI Scan</td>
						</tr>
						<tr><td><input type=checkbox ID="Checkbox7" NAME="Checkbox3"></td>
							<td>Lab work including 24-hour urine collection</td>
						</tr>
						<tr><td><input type=checkbox ID="Checkbox9" NAME="Checkbox5"></td>
							<td>Liver Biopsy</td>
						</tr>
						</table>
						<br />
						<br />The appointments listed below will be scheduled at the University of Washington Medical Center. <b>Our schedules always fill up VERY quickly.</b> 
						<br>
						<table>
						<tr><td><input type=checkbox ID="Checkbox4" NAME="Checkbox4"></td>
							<td>Abdominal Ultrasound</td>
						</tr>
						<tr><td><input type=checkbox ID="Checkbox6" NAME="Checkbox6"></td>
							<td>Transplant Clinic appointment </td>
						</tr>
						</table>
						<br>
						<br>Please contact me at your earliest convenience so I can send to your Kaiser Permanente provider the request for your tests. I can be reached at (206)598-4920.
						<br>
							
						<br>
						<br>Sincerely,
						<br>
						<br>
						Karisa Johnson
						<br>Patient Care Coordinator
						<br>Liver Transplant Team
						
						<br>
						<br>
						<br>CC: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
						<br>
						<br><center><b><font size=-2>Transplant Services</font></b>
						<br><font size=-2>1959 NE Pacific Street, Box 356175, Seattle, WA 98195-6175, 206-598-8828</font></center>	
						
						
<%objRS1.Close
		Set objRS1 = Nothing


'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
		

		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
