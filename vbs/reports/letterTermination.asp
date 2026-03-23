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
					Dim objCmd1
					Dim strValues
					Dim objParm1
					Dim strSQL
					Dim strSQL1
					Dim objRS1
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
			If Len(Request.Form("txtTxID"))>0 then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then
					If objRS("Organ")="Liver" then  %>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					
						<br>Greetings from the University of Washington Liver Transplant Program. We hope that you are doing well, and that your health is good. It has come to our attention that we have not been 
						able to schedule a follow-up appointment for you in the Post Transplant Clinic. Without periodic clinic visits, we are unable to monitor the status of your liver or make adjustments to your immunosuppression medications.
						<br />Further, without at least annual follow-up in our clinic, we will not be able to continue to prescribe your immunosuppression medications.
						<br>
						<br />
						
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterToxicology.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form7">
							<input type="hidden" name="Action" value="Update" ID="Hidden6">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea6">It has come to our attention that your recent urine toxicology screen was positive for marijuana. Based on this finding, you will be required to submit monthly urine drug screen.
							<br><b>Please contact your primary care provider or local medical laboratory  and submit to the following tests every month. I have included 6 lab slips for you to obtain this testing:
							<br>A. Urine Drug Screen: including Cannabinoids (THC)</b></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit6"></form>
						<%end If%>
						<br />
						<br /><b>Failure to undergo such a test will be interpreted the same as a positive test. As a result, you will not be considered for listing until six months following a negative follow-up test. Have the lab fax the result to (206)598-5334.</b>
						<br />
						
						
						<br>Please go to your local lab the first Monday of every month to submit a urine toxicology screen. You will be required to be drug free for 6 months before you can be actively listed for transplant. Please make sure the results are returned to us once completed.
						
						<br>
						<br>Thank you for your attention in this matter.
						
						<br>
					
						<br>Sincerely,
						<br>
						<br>
						<br>The Physicians and Staff of the University of Washington Liver Transplant Program
						<br>
						<br>
						<br>
						<br>Cc: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<%Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS("PatientID")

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
						
						
				<%	
				Else %>
				</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
					
						<br />
						
						
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("txtDenial"))>0 then response.Write""&Replace(Request.Form("txtDenial"),vbCrLf,"<BR>")%>	
						<%else%>
							<form action="LetterToxicology.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" ID="Hidden1">
							<textarea rows=6 cols=100 name="txtDenial" ID="Textarea1">It has come to our attention that your recent urine toxicology screen was positive for marijuana. Based on this finding, you will be required to submit monthly urine drug screen.
							<br><b>Please contact your primary care provider or local medical laboratory  and submit to the following tests every month. I have included 6 lab slips for you to obtain this testing:
							<br>A. Urine Drug Screen: including Cannabinoids (THC)</b></textarea>	
							<br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
						<br />
						<br /><b>Failure to undergo such a test will be interpreted the same as a positive test. As a result, you will not be considered for listing until six months following a negative follow-up test. Have the lab fax the result to (206)598-5334.</b>
						<br />
						
						
						<br>Please go to your local lab the first Monday of every month to submit a urine toxicology screen. You will be required to be drug free for 6 months before you can be actively listed for transplant. Please make sure the results are returned to us once completed.
						
						<br>
						<br>Thank you for your attention in this matter.
						
						<br>
					
						<br>Sincerely,
						<br>
						
						<br>
					
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>Jestine Quinto-Tila
						<br />Kidney Transplant Program Coordinator
						<br />206-598-9071
						<br>
				
				
				
				<%End If
				End If

				
				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
			End If
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
