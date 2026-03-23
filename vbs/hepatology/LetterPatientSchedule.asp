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
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objCmd1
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adText = 200
					adParamInput = 1


					%>
<%     Set objRS = Server.CreateObject("ADODB.Recordset")
	   strOpen = "Select * from PatientDemographic"
	   strOpen = strOpen & " where PatientID="&Request.QueryString("ID")&"  "
	
	   objRS.Open strOpen , Oconn, 1, 3
				
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select * from max_adm.qHepTreatmtList Where (PatientID =" & Request.QueryString("ID")&") and HepID =" &Request.Form("txtHepID")&"  order by InitialDate desc", oConn, 1, 3
		
	    Set objRS2 = Server.CreateObject("ADODB.Recordset")
		objRS2.Open "Select * from max_adm.HepTreatScreen Where VisitType ='Clinic' and HepID =" &Request.Form("txtHepID")&" and ActualDate is Null order by DueDate desc, ActualDate desc   ", oConn, 1, 3
		
	%>
	
	
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="../reports/SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
						
						<%=FormatDateTime(Date,1)%>
						
						<br />
						<br />
						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						
						<br>
						<br />
						<br>RE: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br />DOB: <%=objRS("DOB")%>
						<br />MRN: <%=objRS("HospitalNum")%>
						<br>
						<br>
						<br>This letter is to remind you about your next due clinic visit around the <%if not objRS2.EOF then response.write objRS2("DueDate")%> and laboratory test schedule for treatment of your liver disease at the University of Washington Medical Center.
						
						<br />
						<br />				
						<b>Our schedules always fill up VERY quickly.</b> Please contact our Program Coordinator, Mike McCown at 206-598-3270 to schedule these appointments in Hepatology Clinic.
						<br />
						<br />If you have any questions, please plan to discuss them with me at your next visit or reach me via telephone at <%if objRS1("NCID")="245" then response.write "(206)598-4615"%><%if objRS1("NCID")="484" then response.write "(206)598-1687"%>.
						<br>
							
						<br>
						<br>Sincerely,
						<br>
						<br>
						<% If objRS1("NCID")="245" Then %>
						<br>Diane Guzek, RN
						<br>Hepatology Clinic
						
						<%end if %>
						<% If objRS1("NCID")="484" Then %>
						<br>Suzie McDowell, RN
						<br>Hepatology Clinic
						
						<%end if %>
						<br>
						<br>
						<br>
						<br>
						<br>
						<br><center><b><font size=-2>Liver Care Line</font></b>
						<br><font size=-2>1959 NE Pacific Street, Box 356175, Seattle, WA 98195-6175, 206-598-8828</font></center>	
						
						
<%      objRS1.Close
		Set objRS1 = Nothing
		objRS2.Close
		Set objRS2 = Nothing


       'Close and dereference database objects
		objRS.Close
		Set objRS = Nothing
		
		

		
					oConn.Close
					Set oConn = Nothing%>
					</p>
	</body>

</html>
