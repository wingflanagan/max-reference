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
					Dim objRS3
					Dim objCmd3
					Dim objRS2
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim objParm1
					Dim objCmd1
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
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then
					
						Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1" , oConn, 1, 3%>
						
						</p>
						<br>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						<p>
						<%=FormatDateTime(Date,1)%>
						<br>
						<br>
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>RE: <%=objRS("FirstName")&" "& objRS("MiddleName")&" "& objRS("LastName")%>
						<br>DOB: <%=objRS("DOB")%>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. "%><%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<br>We hope this letter finds you well! Thank you for choosing the University of Washington Medical Center, (UWMC) for your kidney transplantation needs. 
						<b>This letter is a yearly review. We want to make sure you are in optimal health and that transplant is still a safe treatment choice for you. Your current listing status is active. This means that you are able to receive organ offers.</b>
						<br />
						<br /><b>We look forward to assisting you through your transplant process. Please do not hesitate to contact your Transplant Nurse Coordinator <%=objRS("EmployFName")&" "& objRS("EmployLName")&", "&objRS("Prefixe")%>, with any questions or concerns at <%=objRS("Phone")%>.</b>   
						<br />
						<br /><b>Chart Review:</b>
						<br />
						<br />Review of your chart reveals that we need the following items updated to maintain your clearance for transplant and to maintain your current status on our transplant list: 
						<b>Do complete these requirements prior to deadline to prevent a change on your listing status. Please call the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to arrange the testing at UWMC. </b>
						
						<br>
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Required=1 and StudyDate is Null and (ReferralID =" &Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<ul><!-- #include file="requiredKPItemsDisplay.inc" --></ul></b>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Routine=1 and StudyDate is Null and (ReferralID =" &Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<ul><!-- #include file="routineKPItemsDisplay.inc" --></ul></b>
						
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
					
						
						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Phase2=1 and StudyDate is Null and (ReferralID =" &Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<ul><!-- #include file="phase2KPItemsDisplay.inc" --></ul></b>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
					    
					    <%Set objRS2 = Server.CreateObject("ADODB.Recordset")
                          objRS2.Open "Select* from AdditionalStudies where Miscellaneous=1 and StudyDate is Null and (ReferralID =" &Request.QueryString("Referral")&")", oConn, 1, 3
                        If not objRS2.EOF then%>
						<ul><!-- #include file="miscKPItemsDisplay.inc" --></ul>
						<%end If 
						objRS2.Close
					    Set objRS2 = Nothing%>
						
						</b>
						<p><b>Histocompatibility Lab: </b>
						As a reminder, please make sure that when you receive that mailer from the Histocompatibility Lab in Seattle that you have your blood drawn and the sample mailed back to them immediately.
						<b> If you do not have a recent blood sample in the Histocompatibility Lab, you may be bypassed for a kidney offer.</b>
						<br />
						<br /><b>Living Kidney Donation Option: </b>
						We would like to again emphasize that while organs are available from deceased donors (i.e. cadavers) that given the prolonged waiting times, your outcome would be significantly better from a living donor. If you would like us to share information about living donor program to you or someone you know please contact us.
						<br />
						<br />Thank you for helping us with your transplant experience and for your understanding of the requests. 
						<br>
						<br>Sincerely,
						<br>
						<br>Transplant Team
						<br>University of Washington Medical Center Transplant Services
						
						

						
					
				<%End IF
				'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing
		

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
