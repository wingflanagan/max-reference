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
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					dim conn_tatyana

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")
					conn_tatyana.Execute("SET lockmode session where readlock = nolock")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


                    Set objRS = Server.CreateObject("ADODB.Recordset")
					strSQL = "Select * from PatientDemographic Where PatientID =" & Request.QueryString("ID") &" "
					objRS.Open strSQL, oConn,1 , 3
					
					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select * From ImmunoReview Where ReviewID="&Request.QueryString("Review")&"  " , oConn, 1, 3
					
					Set objRS3 = Server.CreateObject("ADODB.Recordset")
						    objRS3.open "SELECT label=test_mcode_label, code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE (pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"') and collect_dttm= date('"&objRS2("LabDate")&"') ",conn_tatyana ,1,3

                            Set objRS4 = Server.CreateObject("ADODB.Recordset")
					    	objRS4.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate= '"&objRS2("LabDate")&"' " , oConn, 1, 3

                
                     Set objRS5 = Server.CreateObject("ADODB.Recordset")
					objRS5.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and StartDate<='"&Date&"'  and (StopDate >'"&Date&"' or StopDate Is null) order by StartDate" , oConn, 1, 3


					if not objRS2.EOF then%>
						</p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="70%"></td>
							<td width="30%" align=right><img src="smallUWMC.jpg"></td>
							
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
						<br>Dr. <%=objRS2("MDReview")%> has reviewed your laboratory values dated <%=objRS2("LabDate")%>:
						<br /> 
						    <%
                            Do While Not objRS3.EOF
							response.write objRS3("label")&": "
							if ISNumeric(objRS3("LabValue")) then
							response.write Round(objRS3("LabValue"),2)&"; "
							else
							response.write objRS3("LabValue")&"; "
							End If

							objRS3.MoveNext
							Loop
							
							Do While Not objRS4.EOF
							response.write objRS4("LabType")&": "
							if ISNumeric(objRS4("LabValue")) then
							response.write Round(objRS4("LabValue"),2)&"; "
							else
							response.write objRS4("LabValue")&"; "
							End If

							objRS4.MoveNext
							Loop%>
						
						<br>
						
						<br /> Based on your most recent blood levels, no change in immunosuppression medication dosage 
						is recommended at this time.
						According to our transplant medication records, your current immunosuppression medications are:
						 <%Do While Not objRS5.EOF
						    if objRS5("Immuno")="Tac" then
						    response.write "<br>Tacrolimus at "&objRS5("Dose")&" "&objRS5("Frequency")
						    else
						    response.write "<br>"&objRS5("Immuno")&" at "&objRS5("Dose")&" "&objRS5("Frequency")
						    End If
						    objRS5.MoveNext
						Loop%>
						<br>
						<br>If the above dose is not what you are currently taking, please contact our transplant nurse coordinators at 206-598-6651.
						<br>
						<br>
						
						
						<br>Sincerely,
						<br>
					
						<br>
						<br /><%=objRS2("MDReview")%>, M.D.
						<br>University of Washington Liver Transplant Program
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
							objParm1.Value = Request.QueryString("ID")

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
						
				<%	End IF
				
				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS5.Close
					Set objRS5 = Nothing
				    objRS3.Close
					Set objRS3 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
				    conn_tatyana.Close
				    Set conn_tatyana = Nothing
					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>