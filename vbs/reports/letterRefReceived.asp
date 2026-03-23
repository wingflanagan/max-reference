<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim objUser
					Dim note
					Dim patno

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployFName, EmployLName, Prefixe, Fax, Phone, Title  FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					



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
					If Len(Request.QueryString("Referral"))>0 then
					objParm.Value = Request.QueryString("Referral")
					Else
					objParm.Value = Request.Form("txtRefID")
					End IF


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>
					
					    </p>
					    <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<p>
						<br><%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then  Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
				
				    	<p>
						<br>This letter confirms that we have received your referral paperwork for a kidney transplant evaluation from Dr. <%=objRS("ReferrerFName")&" "&objRS("ReferrerLName")%>. We are working on scheduling you for an initial appointment and our goal is to contact you as soon as possible at
						<%
						if len(objRS("HomePhone"))>0 then
						    response.write " your home phone: "&objRS("HomePhone")
						
						    if Len(objRS("CellPhone"))>0  then
						        if objRS("HomePhone")<> objRS("CellPhone") then
						        response.write " and your cell phone: "&objRS("CellPhone")
						        end if
						    End if        
						else
						    If  Len(objRS("CellPhone"))>0 then
						     response.write " your cell phone: "&objRS("CellPhone")
						     End if
						end if
						 %>.  
						<br />
						<br />We have also notified Dr. <%=objRS("ReferrerLName")%>'s office that this referral request has been received. If you have any questions or need to update your contact information, please do not hesitate to call <%=objRS("CoordFName")&" "&objRS("CoordLName")%> at <%=objRS("CoordPhone") %>.
						<br />
						<br />Thank you for choosing the Kidney Transplant Program at University of Washington Medical Center for your care.
						<br>					
						<br>
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Kidney Transplant Team
						<br>University of Washington Medical Center
					
				<%

				'Close and dereference database objects

                    objUSER.Close
					Set objUSER = Nothing
					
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
