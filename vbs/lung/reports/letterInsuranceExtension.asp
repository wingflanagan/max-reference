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
					Dim adParamInput,primDx,firstListed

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

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
	                objRS1.Open "Select * from LungEmployees Where EmployeeLogin='" &Session("user_id")& "' ", Oconn, 1, 3


					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from PreTxLungClinical Where (PatientID =" & objRS("PatientID")&") order by ReferralID desc ", oConn, 1, 3

                    Set oRS2 = Server.CreateObject("ADODB.Recordset")
					oRS2.Open "Select * from LungCommitteeConf Where (ReferralID =" & oRS1("ReferralID")&") order by Committee desc ", oConn, 1, 3

                    Set oRS3 = Server.CreateObject("ADODB.Recordset")
					oRS3.Open "Select * from max_adm.qLungFirstListed Where (ReferralID =" & oRS1("ReferralID")&")  ", oConn, 1, 3
					If Not oRS3.EOF Then firstListed = oRS3("FirstListed")

                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "LetterLungPatient"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = oRS1("ReferralID")


					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					If Len(oRS1("PrimDx")) > 0 Then primDx = Lcase(oRS1("PrimDx"))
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
						    </td>
							<td width="35%">
							<br /><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Financial Counseling Office<o:p></o:p></span></b>
							<br /><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>1959 NE Pacific Street</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Box 356175</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Seattle, WA 98195-6175</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-1444</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Fax: (206)598-6179</span>
							<br />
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
						<br><%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("FirstName")&" "&objRS("LastName")%> is a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%>
						with <%=primDx%>. Dr. <%=objRS2("ReferrerFName")&" "& objRS2("ReferrerLName")%> referred <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC)
						for lung transplant evaluation.<br>
						<br><%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> was placed on the waitlist on <%=firstListed%>. Unfortunately, donor lungs have not yet become available for <%If objRS("Gender")="M" then Response.write "him"%> <%if objRS("Gender")="F" then Response.Write "her"%>. <%If objRS("Gender")="M" then Response.write "He "%> <%if objRS("Gender")="F" then Response.Write "She "%>remains a suitable candidate for transplant .
						I would like to request an extension of <%If objRS("Gender")="M" then Response.write "his"%> transplant authorization. Please find attached recent notes and diagnostic study reports.

					     <br />
						<br>Please review the enclosed information and provide an updated authorization for
						<% if not oRS2.EOF then %>
						<%If oRS2("OrganSubType")="Bilateral" then Response.write "bilateral" else if (oRS2("OrganSubType")="Left or bilateral" or oRS2("OrganSubType")="Right or bilateral" or oRS2("OrganSubType")="All") then Response.write "single and bilateral" else Response.write "single"%>
						<%End If %>
						 lung transplantation and the lifelong medical care and medication that will be required after transplant.
						If you need any additional information, please contact us.

						<br>
						<br>Sincerely,
						<br><img src="../images/Mulligan Signature.jpg">
						<br>Michael S. Mulligan, MD
						<br><i>Lung Transplant Team</i>
						<br><i>University of Washington Medical Center</i>
						<br>
						<br>cc: Kim Hoffman, MN, RN
						<br>cc: UW Medicine Financial Services
				<%
				    objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

				oRS1.Close
				Set oRS1 = Nothing
				oRS2.Close
				Set oRS2 = Nothing
				oRS3.Close
				Set oRS3 = Nothing

				objRS1.Close
					Set objRS1 = Nothing
				End If

				'Close and dereference database objects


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
