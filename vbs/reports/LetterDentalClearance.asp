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
					Dim objRS2
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					dim objCmd1
					Dim objParm
					Dim objParm1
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
					objCmd3.CommandText = "qpagePatientInfo"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")



					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from qNurseEmail where (PatientID =" & Request.QueryString("ID")&") and Organ<>'Liver' order by ReferralDate desc ", oConn, 1, 3
            

					If not objRS.EOF then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<p>
						To Patient: Please give form to your dental provider.
						<br>
						<br>
						To Whom It May Concern:
						<br>
						<br>
						Your patient is undergoing an evaluation for transplantation. As a routine part of the evaluation, patients are required to have a current assessment of their dental health. Patients need to be cleared for any dental abscess or infection. Please complete the following when the assessment is complete and send to:
						<br>
						
						<center>
						<p>UWMC Kidney/Pancreas Transplant Services
						<br>Attn: <%=objRS1("EmployFname")&" "&objRS1("EmployLname")%>, RN
						<br>1959 NE Pacific Street, Box 356174
						<br>Seattle, WA 98195-6174
						<br>
						<br><b><u>FAX to (206)598-2201</u></b>
						<br>
						<br><b><font size="+1">Dental Clearance for Pre-Kidney Transplant Evaluation</font></b>
						</center>
						<br>
						<table border=0 cellpadding="0" cellspacing="0"  width="100%">
						<tr>
						    <td width="50%" >Patient Name: <u><%=objRS("FirstName")&" "& objRS("LastName")%></u></td>
						    <td height ="50" width="50%">DOB: <u><%=objRS("DOB")%></u></td>
						</tr>
						<tr>
						    <td height ="50">1. Dental Condition:</td>
						    <td>GOOD &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; FAIR &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; POOR</td>
						</tr>
						<tr>
						    <td height ="50">2. Are teeth and gums free of infection?</td>
						    <td>YES &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; NO</td>
						</tr>
						<tr>
						    <td height ="50">3. If no, what is the treatment plan?</td>
						    <td></td>
						</tr>
						<tr>
						    <td colspan="2" height ="20">___________________________________________________________________________</td>
						   
						</tr>
						<tr>
						    <td height ="50">4. Date of Exam: ___________________ </td>
						    <td></td>
						</tr>
						<tr>
						    <td colspan="2" height ="30">Dentist Name (printed): <u><input type=text size=40 style="border-style: solid; border-width: 0px 0px 1px 0px;" ></u> </td>
						   
						</tr>
						<tr>
						    <td colspan="2" height ="30">Dentist Signature: ____________________________________ </td>
						   
						</tr>
						<tr>
						    <td colspan="2" height ="30">Office Phone Number: <u><input type=text size=20 style="border-style: solid; border-width: 0px 0px 1px 0px;" ></u> Office Fax Number: <u><input type=text size=20 style="border-style: solid; border-width: 0px 0px 1px 0px;" ></u></td>
						   
						</tr>
						</table>
						<br>** After transplant, patients should receive antibiotic prophylaxis as recommended by the American Heart Association.
						<br>
						<br>
						<center><font size="-1"><b>Transplant Services</b><br>1959 NE Pacific Street, Seattle, WA 98195 &nbsp;&nbsp;&nbsp; <%=objRS1("Phone")%></font></center>
						
							
					
				<%	End If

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
