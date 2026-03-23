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
					Dim strSQL2
					dim objCmd2
					Dim objParm2
					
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


                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute


' *******************************************************************************************************
' * Step1: Display the letter for interested potential candidates
' *******************************************************************************************************
					Set objCmd1 = Server.CreateObject("ADODB.command")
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
						
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
				
				
					<%=Monthname(Month(Date))&" "&Day(Date)&", "&Year(Date)%>
						<br>
						<br>
						<br><%=objRS1("FName")&" "& objRS1("LName")%><%if len(objRS1("Prefixe"))>0 then response.write ", "&objRS1("Prefixe") else response.write ", MD" %>
						<%If Len(objRS1("Address1"))>0 then response.write"<br>"&objRS1("Address1")%>
						<%If Len(objRS1("Address2"))>0 then response.write"<br>"&objRS1("Address2")%>
						<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
						<br>Phone:  <%=objRS1("Phone")%>
						<br>Fax:  <%=objRS1("Fax")%>
						<br>
						<br>
						<br>CC: <%=objRS2("Lastname")&", "&objRS2("firstname")&" "&objRS2("middlename")%>  (DOB: <%=objRS2("DOB")%>)
						<br />
						<br>
						<br>Dear Dr. <%=objRS1("LName")%>,
						<br>				
						<br>
						<br>Thank you for referring your patient to the University of Washington Medical Center Liver Transplant Program. Enclosed is a comprehensive summary of our consultation and evaluation. 
						<br />
						<br>If you have any questions or concerns, please don't hesitate to call the transplant nurse coordinator at (206)598-4780.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<table border="0" cellpadding="0" cellspacing="0" width="100%" >
						<tr>
						<td width="37%"><font size="-1">Scott W. Biggins, MD
						<br>Co-Director
						<br>Liver Transplant Program</font>
						
						</td>
						
						<td width="37%"><font size="-1">Jorge D. Reyes, MD
						<br>Co-Director 
						<br>Liver Transplant Program</font>
						
						</td>
						
						<td width="26%"><font size="-1">Renuka Bhattacharya, MD
						<br>Medical Director
						<br>Liver Transplant Program</font>
						
						</td>
						
						</tr>
						
						</table>
						<br />
						<br />
						<br />
						<br />
						<br />
						<br />
						<br />
						<br />
						
						<center><font size="-1">Liver Transplant Services
						<br />University of Washington Medical Center
						<br />1959 NE Pacific Street, Box 356175
						<br />Seattle, WA 98195-6175</font></center> 
					
		        	  <p style="page-break-before: always">
					
				<%objRS1.MoveNext
							Loop

				'Close and dereference database objects


					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing
					
					
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
