<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>


					<%
					Dim oConn
					Dim conn_tatyana
					Dim adCmdStoredProc
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim ofield
					Dim objParm2
					Dim ObjRS2
					Dim objParm1
					Dim objRS1
					Dim strOpen
					Dim objParm
					Dim ObjRS
					Dim adText
					Dim Counter
					Dim MindRS1
					Dim adVarChar
					Dim conn_mind
					Dim MRN
					DIm sql
					Dim adInteger
					Dim minddate
					Dim adDate
	            	Dim maxdate
	            	Dim objCmd1
	            	maxdate=""
	            	Dim requestedMonths 
	            	Dim LookUpDate
	            	Dim note

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					
                    adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
	
			

<%
		Set objRS = Server.CreateObject("ADODB.recordset")
		objRS.Open "Select* from max_adm.listLiverTxOver1Year where LastLabsDate < = '"&Request.Form("txtStart")&"' order by LastLabsDate ", oConn, 1, 3
			

 Do while not objRS.EOF%>
                        <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<hr>
						
						<%=FormatDateTime(Date,1)%>
						<br />
						<br />
						<br /><%=UCase(objRS("FirstName"))&" "& UCase(objRS("LastName"))%>
						<br><%=objRS("Address")%>
					    <br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")%>
						<br>
						<br>
						<br>Dear
						<%If objRS("Gender")="M" then %>
						Mr. 
						<%else %>
						Ms. 
						<%End If%>
						
						<%=objRS("LastName")%>
						<br>
						<br>In reviewing your medical record, it has come to our attention you are past due for your lab testing. Your transplant team needs to have your blood test results in order to continue monitoring how well your graft is working, and make appropriate recommendations for medications and lab frequency. Please have your lab draw completed within the next week.
						<br>
						<br>We have enclosed a new standing lab order. The following lab tests need to be performed with each collection: BMP, HFP, GGT, CBC (complete blood count), PT/INR (synthetic function), Mg (magnesium), and P (phosphate). An immunosuppression level should also be collected with each blood draw. The test is determined by the type of immunosuppression medication you are taking.
						<br>
						<br>Your nurse coordinator will contact you with any recommended changes to your medication dosages once the results are reviewed by your transplant physician.
						<br>
						<br>If you have had recent laboratory testing which has not been received by our center, please let us know at 206-598-4920, so that we can work together to obtain these results.
						<br>
						<br>Please contact us if you have any questions or concerns.
						<br>
						<br>
						<br>Sincerely,
						<br>
						
						<br>The Physicians and Staff of the University of Washington Liver Transplant Program
						<br>
						
						<br>
						<br>
						<br>Cc: UMWC Medical Records (U<%=objRS("HospitalNum")%>)
						<br>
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
						
							

							<br><%=objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")%>
							<%if Len(objRS1("Address1"))>0 then %>
							<br><%=objRS1("Address1")%>
							<%End If%>
							<%if Len(objRS1("Address2"))>0 then %>
							<br><%=objRS1("Address2")%>
							<%End If%>
							<br><%=objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")%>
							<br>
							
							
							<%objRS1.MoveNext
							Loop
                            'Close and dereference database objects
						objRS1.Close
						Set objRS1 = Nothing%>

<p style="page-break-before: always">

<%objRS.MoveNext
Loop

response.write note

'Close and dereference database objects
objRS.Close
Set objRS = Nothing

					
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
