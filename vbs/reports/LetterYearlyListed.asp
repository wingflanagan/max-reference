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
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
				<%  ' *******************************************************************************************************
					'  if the patient is a living donor
					' *******************************************************************************************************	
				if objRS("PatientType")="Donor" then%>
				
					
						
									
				<%  ' *******************************************************************************************************
					'  if the organ is Liver
					' *******************************************************************************************************	
				elseif objRS("Organ")="Liver" then%>
				
					
						
				<%	' *******************************************************************************************************
					'  if the organ is KP
					' *******************************************************************************************************	
				else%>
					<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br><%=objRS("ReferrerFName")&" "& objRS("ReferrerLName")%><%if Len(objRS("ReferrerPrefixe"))>0 then response.Write ", "&objRS("ReferrerPrefixe") else response.Write ", MD"%>
						<%If Len(objRS("ReferrerAgency"))>0 then response.write"<br>"&objRS("ReferrerAgency")%>
						<br><%=objRS("ReferrerAddress")%>
						<br><%=objRS("ReferrerCity")&", "&objRS("ReferrerState")&"  "&objRS("ReferrerZip")%>
						<br>FAX: <%=objRS("ReferrerFax")%>
						<br>
						<br>CC: <%=objRS("FirstName")&" "& objRS("LastName")&" DOB: "&objRS("DOB")%>
						<%if len(objRS("Center"))>0 then response.Write "<br>"&objRS("Center")%>
						<br>
						<br>Dear Dr. <%=objRS("ReferrerLName")%>,
						<br>				
						<br>We are writing regarding your patient, <%=objRS("FirstName")&" "& objRS("LastName")%>, who has been evaluated with our program for Kidney Transplant. Review of your patient's chart reveals that we will need the following items updated to remain active on our transplant list. 
						
						<dl><dd>
						<!-- #include file="pendingItemsDisplay.inc" -->
						
						</dd></dl>
						<p>
						<%If InStr(objRS("ReferrerAgency"),"Group Health")=0 and InStr(objRS("ReferrerAgency"),"GHC")=0  then  %>
						    <%if objRS("EmployLName")="Havens" then %>
						    Please let us know how you prefer to have the testing completed. <b>The patient can call our Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %> to arrange the testing at UWMC</b>. If you have any questions, please contact us. We apologize for the interruption but we need to make sure the transplant process is as safe as we can make it for your patient and these test results will assist us with that mission.
						    <%else %>
						    Please let us know how you prefer to have the testing completed. <b>The patient can call the Program Coordinator, <%=objRS("CoordFName")&" "&objRS("CoordLName") %> at <%=objRS("CoordPhone") %>  to arrange the testing at UWMC</b>. If you have any questions, please contact us. We apologize for the interruption but we need to make sure the transplant process is as safe as we can make it for your patient and these test results will assist us with that mission.
						    <%end if%>
						<%end if %>    
						<br />
						<br />If the required testing has been completed, please have your office fax records to 206-598-2201.
						<br>
						<br>Lastly, we would greatly appreciate your help in reminding patients to tell us when their contact numbers and other information changes. As you know, <b>UNOS regulations only allow us one hour to find patients when they come up as a candidate for deceased donor transplant. Furthermore if their PRA sample is not current in the HLA lab they may be bypassed for a kidney they would otherwise be eligible for</b>.
						<br>
						<br>Thank you for helping us with your patient's transplant experience and for your understanding of the requests.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br><%=objRS("EmployFName")&" "& objRS("EmployLName")%>, <%=objRS("Prefixe")%>
						<br>Clinical Transplant Coordinator
						<br>UWMC Transplant Services
					
						
				<%end If%>	
				
					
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
