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
					Dim objCmd2
					Dim oConn
					Dim objParm1
					Dim strValues
					Dim strSQL
					Dim objCmd
					Dim strSQL1
					Dim oRS2
					Dim oRS3
					Dim objParm
					Dim objParm2
					Dim icounter
					Dim adCmdText
					Dim oRS1
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim RSUser
					Dim objRSNC
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Set RSUser =  Server.CreateObject("ADODB.Recordset")
					RSUser.Open "Select * from Employees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for insurance screen
' *******************************************************************************************************
					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qInsuranceForm"
					objCmd.CommandType = adCmdStoredProc

					objParm1.Name = "inID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("inID")
					objCmd.Parameters.Append objParm1

					Set objRS = objCmd.Execute



					If not objRS.EOF then

					Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				    objRSNC.Open "Select * from qNurseEmail where PatientID ="&objRS("PatientID")&" and Organ='Liver' order by ReferralDate desc ", Oconn, 1, 3

                    Set oRS2 = Server.CreateObject("ADODB.Recordset")
					oRS2.Open "Select * from CommitteeConf Where (ReferralID =" & objRSNC("ReferralID")&") order by Committee desc ", oConn, 1, 3


                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "LetterLungPatient"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = objRSNC("ReferralID")


					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
                    %>

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>

						</tr>
						</table>
						<br><hr>
						<p>
						<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<table border=0 cellpadding="0" cellspacing="0" width="70%" ID="Table2">
						<tr><td ><span style='font-size:9.0pt;font-family:"Arial"'>Payor Name: </td>
							<td><%=objRS("GroupName")%></td>
						</tr>


						<tr><td >Network: </td>
							<td><%=objRS("NetworkName")%></td></tr>

						<tr>
							<td>Policy: </td>
							<td><%=objRS("PolicyID")%></td>
						</tr>
						<tr>
							<td></td>
							<td></td>
						</tr>
						<tr>
							<td>Attention: </td>
							<td><%=objRS("CaseManager")%></td>
						</tr>
						<tr>
							<td>Phone: </td>
							<td><%=objRS("AuthPhone")%></td>
						</tr>
						<tr>
							<td>Fax: </td>
							<td><%=objRS("Fax")%></td>
						</tr>
						<tr><td ><br></td>
							<td></td>
						</tr>
						<tr>
							<td>RE: </td>
							<td><%=objRS("FirstName")&" "& objRS("MiddleName")&" "& objRS("LastName")%> DOB: <%=objRS("DOB")%></td>
						</tr>

						</table>

						<br>To Whom It May Concern:
						<br>
						<br>I would like to request authorization for an initial consult and 3-day outpatient work-up evaluation, including social work and nutrition assessments, in consideration of orthotopic liver transplantation for <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>, a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%>
						diagnosed with end stage liver disease with <%=Lcase(Right(objRSNC("PrimDx"),Len(objRSNC("PrimDx"))-6))&" "&objRSNC("PrimDxSpecify")%><%if Len(objRSNC("SecDx"))>0 then response.write " secondary to "& Lcase(Right(objRSNC("SecDx"),Len(objRSNC("SecDx"))-6))&" "&objRSNC("SecDxSpecify")%>.
						<br />

						<table>
					        <tr>
					            <td>The following tests will be conducted:</td>
					            <td></td>
					            <td>Lab Procedures:</td>
					            <td></td>
					        </tr>
					        <tr>
					            <td>Chest X-Ray</td>
					            <td>71020</td>
					            <td>EtOH Screening</td>
					            <td>82055</td>
					        </tr>
					        <tr>
					            <td>Abd CT/CTA</td>
					            <td>74160/74170/74175</td>
					            <td>URN/Drug Screening</td>
					            <td>80101</td>
					        </tr>
					        <tr>
					            <td>OR Abdominal MRI</td>
					            <td>74181</td>
					            <td>Comp Metabolic</td>
					            <td>80053</td>
					        </tr>
					        <tr>
					            <td>Chest CT</td>
					            <td>71250</td>
					            <td>Hepatic Function</td>
					            <td>80076</td>
					        </tr>
					        <tr>
					            <td colspan="2">(with and without contrast)</td>

					            <td>Acute Hepatitis</td>
					            <td>80074</td>
					        </tr>
					        <tr>
					            <td>Cardiac Stress Test</td>
					            <td>93015/93016/93017/93018/78452/A9502</td>
					            <td>Renal Function</td>
					            <td>80069</td>
					        </tr>
					        <tr>
					            <td>Dietary Evaluation</td>
					            <td>97802</td>
					            <td>Lipid</td>
					            <td>80061</td>
					        </tr>
					        <tr>
					            <td>ABG</td>
					            <td>82803</td>
					            <td>TB Testing(or Quantiferon Test)</td>
					            <td>86481</td>
					        </tr>
					        <tr>
					            <td>ECG/EKG</td>
					            <td>93005</td>
					            <td>ABV</td>
					            <td>86664</td>
					        </tr>
					        <tr>
					            <td>Echocardiogram</td>
					            <td>93307</td>
					            <td>ABO Typing</td>
					            <td>86900</td>
					        </tr>
					        <tr>
					            <td>Antigen Screen</td>
					            <td>86904</td>
					            <td>HIV</td>
					            <td>86689</td>
					        </tr>
					        <tr>
						    <%If objRS("Gender") = "F" Then%>
					            <td>Transvaginal Ultrasound</td>
					            <td>76856</td>
					        	<%If Int((Date()-objRS("DOB"))/365.25) >= 50 Then%>
					            	<td>Rh</td>
					            	<td>86906</td>
					            <%Else%>
					            	<td></td>
					            	<td></td>
					            <%End If
					        End If%>
					        </tr>
						</table>

						<br>
						<br>Pre-transplant evaluation will be assessed to determine whether or not there are any contraindications to liver transplantation.
						Dr. <%=objRS2("ReferrerFName")&" "& objRS2("ReferrerLName")%> first referred <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC)
						for possible liver transplantation on <%=objRS2("ReferralDate") %>.
						<br>
						<br />Please do not hesitate to contact me if any questions arise. Thank you very much for your prompt attention to <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s case.

						<br>
						<br>Sincerely,
						<br>

						<br>
						<br><%=RSUser("EmployFName")&" "& RSUser("EmployLName")%>
						<br /><%=RSUser("Title") %>
						<br />Ph#: <%=RSUser("Phone") %>
						<br />Fax: <%=RSUser("Fax") %>
						<br />
						<br>
						<br />cc: <%=objRSNC("EmployFName")&" "& objRSNC("EmployLName")&", "&objRSNC("Prefixe")&", "&objRSNC("Phone")%>
						<br />cc: UWMC Financial Services




				<%
				    objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

				oRS2.Close
				Set oRS2 = Nothing

				objRSNC.Close
				Set objRSNC = Nothing

				End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objCmd = Nothing

					RSUser.Close
					Set RSUser = Nothing


					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
