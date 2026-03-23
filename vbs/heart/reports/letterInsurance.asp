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
					Dim adParamInput,rs

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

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



					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from qHeartSummary Where (PatientID =" & objRS("PatientID")&") order by ReferralDate desc ", oConn, 1, 3


					Set objRS2 = Server.CreateObject("ADODB.recordset")
					objRS2.Open "Select * from qPhysicians where PatientID ="&objRS("PatientID")&"  and Referring = '1' ", Oconn, 1, 3
					If objRS2.EOF Then
						Response.Write "<H3>You must first assign a referring provider on the Providers screen.</H3>"
						Response.End
					End If
                    Set rs = oConn.Execute("SELECT p.PrimDx,p.PrimDxSpecify from WorkupHeart w,PreTxHeartClinical p" & _
					" WHERE w.PatientID = " & objRS("PatientID") & " AND w.Status != 'Inactive' AND w.PatientID = p.PatientID" & _
					" ORDER BY w.ReferralDate desc")
                    %>

						<p>

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>

						</tr>
						</table>
						<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="65%">Date: <%=Date%>
						    <br />
						    <br /><span style='font-size:12.0pt;font-family:"Arial"'>Payor Name: <%=objRS("GroupName")&" "&objRS("PlanName")%>
						    <br />Network: <%=objRS("NetworkName")%>
						    <br />Policy#: <%=objRS("PolicyID")%>
						    <%if len(objRS("GroupID"))>0 then response.write "<br>Group#: "&objRS("GroupID")%>
						    <%if Len(objRS("SubName"))>0 then response.write "<br>Subscriber: "&objRS("SubName")%>
						    <%if Len(objRS("Relationship"))>0 then response.write "<br>Subscriber Relationship to Patient: "&objRS("Relationship")%>
						    <%if Len(objRS("SubEmployer"))>0 then response.write "<br>Subscriber Employer: "&objRS("SubEmployer")%>
						    <br />
						    <br />Attention: <%=objRS("CaseManager")%>
						    <br />Phone: <%=objRS("AuthPhone")%>
						    <br />Fax: <%=objRS("Fax")%>
						    <br />
						    <br />RE: <%=objRS("FirstName")&" "& objRS("MiddleName")&" "& objRS("LastName")%>
						    <br />DOB: <%=objRS("DOB")%>
							<%If Not rs.EOF Then%>
								<br/>Dx: <%=rs("PrimDx")%>&nbsp;<%=rs("PrimDxSpecify")%>
							<%End If%>
						    </td>
							<td width="35%">

							<br /><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Financial Counseling Office<o:p></o:p></span></b>
							<br /><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Heart Transplant Program<o:p></o:p></span></b>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>1959 NE Pacific Street</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Box 356142</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Seattle, WA 98195-6142</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5084</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Fax: (206)598-6179</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Att: Jessica Akraba</span>
							<br />
							<br />
							<br />
							<br />
							<br />
							</td>
						</tr>


						</table>
						<form action="LetterInsurance.asp?inID=<%=Request.QueryString("inID")%>" method=post name=frmDisplay ID="Form2">
						<input type="hidden" name="Action" value="Update" >

						<span style='font-size:12.0pt;font-family:"Arial"'>
						Dear Medical Director,
						<br>
						<br>I would like to request authorization for orthotopic heart transplantation for <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("FirstName")&" "&objRS("LastName")%>, a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%>
						diagnosed with end stage heart failure secondary to <%=Lcase(oRS1("PrimDx"))%><%If Len(oRS1("PrimDxSpecify"))>0 Then Response.Write " "&Lcase(oRS1("PrimDxSpecify"))%>.
						<br />
						<br />Dr. <%=objRS2("FName")&" "& objRS2("LName")%> first referred <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC)
						for possible heart transplantation in <%=oRS1("ReferralDate")%>. <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s pre-transplant evaluation has revealed no contraindications to heart transplantation.
						Evaluation studies are enclosed for your review.
						<br>
						<br>Currently, <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> is suffering multiple complications of heart disease including: decreased cardiac
						function, as well as increasing fatigue and decreased quality of life.
						<br />
						<br />Overall, we consider <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to be an acceptable candidate for heart transplantation.
						<%If objRS("Gender")="M" then Response.write "He "%> <%if objRS("Gender")="F" then Response.Write "She "%>has been approved by our transplant committee and we plan to place <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s name on the active waiting list as soon as authorization is obtained from your agency.

						 <br />
						<br>Please do not hesitate to contact our Financial Counselor at (206)598-5084 if any questions arise. Thank you very much for your prompt attention to <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s case.

						<br>
						<br>Sincerely,
						<br>
						<%
							Set objRS1 = oConn.Execute("SELECT b.* FROM Providers a,Physicians b" & _
							" WHERE a.PatientID = " & objRS("PatientID") & _
							" AND a.Inactive = 0" & _
							" AND a.Referring = 0" & _
							" AND a.PhysicianID = b.PhysicianID" & _
							" ORDER BY isnull(a.Attending,0) desc")
							If Not objRS1.EOF Then%>
								<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
								<br><%=objRS1("Address1")%>
								<br><%=objRS1("Address2")%>
								<br><%=objRS1("City")%>, <%=objRS1("State")%>&nbsp;<%=objRS1("Zip")%>
								<%
							End If
							objRS1.Close
							Set objRS1 = Nothing
						%>
						<br>
						<br />cc: Sue Moore, RN
						<br />cc: UWMC Financial Services




				<%
				    objRS2.Close
					Set objRS2 = Nothing


				oRS1.Close
				Set oRS1 = Nothing


				End If

				'Close and dereference database objects

					rs.Close
					Set rs = Nothing
					objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objCmd = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
