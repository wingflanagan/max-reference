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
						<br>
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
						<br>On behalf of the University of Washington Medical Center Transplant Staff, I would like to thank you for
						your interest in our <%=objRS("Organ")%> Transplant Program. Our transplant team would like to meet with you and
						your family in an effort to provide necessary information about transplantation at the University of Washington.
						We will provide you surgical, medical, social and financial information regarding transplantation. Smoking is a contraindication to transplantation.
						<br>
						<br>Please ask your primary physician to send us a referral for you and a copy of your medical records.
						<br>
						<br>Enclosed is information on our transplant program that you might be interested in reading and also some general information regarding the University of Washington Medical Center.
						Please complete the enclosed patient demographic form and return it to me as soon as possible in the stamped, addressed envelope provided.
						<br>
						<%If objRS("Organ")="Islet" or objRS("Organ")="Kidney&Islet" then %>
						<br>Labs required before your visit:
						<br>- C peptide
						<br>- glycosated hemoglobin
						<br>- 24 hr urine collection for creatinine clearance and protein
						<br>
						<br>Once you have completed these tests, you will need an appointment with a diabetologist for evaluation related to islet cell transplantation.
						This can be arranged here at the University of Washington Diabetes Care Center. Their phone is 206-598-4882.
						After your visit there then please call me at your convenience to set up your initial appointment with our transplant staff. I will be happy to assist you or to provide further information.
						For housing information, please contact our social worker at (206)598-4676.
						<br>
						<br>You and/or your medical insurance will be responsible for the laboratory fees and costs of your appointments with your diabetologist and
						the transplant clinic. The research study coordinator, Beth Aaron can provide you with more information about the research study and what expenses are covered
						under that program. Beth can be reached at 206-543-9322.
						<%Else%>
						<br>Please call me at your convenience to set up your initial appointment with our transplant staff.
						I will be happy to assist you or to provide further information.
						For financial and insurance questions, please contact our financial office at (206)598-6469. For housing information, please contact our social worker at (206)598-4676.
						<br>
						<br>Please plan to attend our transplant educational class. The class covers medications, advantages and disadvantages
						of transplantation.
						<%end If%>
						<br>
						<br>Once again, thank you for your interest and I look forward to hearing from you in the near future.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br><%=objRS("Title")%>
						<br>UWMC Transplant Services
						<br>Phone: <%=objRS("Phone")%> Fax: <%=objRS("Fax")%>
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
