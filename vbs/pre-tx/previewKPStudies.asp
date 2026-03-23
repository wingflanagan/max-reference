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
					Dim objCmd
					Dim objCmd1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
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

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfoReferral"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute
					%>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS("LastName")%>, <%=objRS("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS("HospitalNum")%>  DOB: <%=objRS("DOB")%></b></Font></td>
							</tr>
					</table>

					<hr>


				<%					
					
					 Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&")  and Len(StudyDate)>0 Order by SortBy desc, StudyDate  DESC, Study", oConn, 1, 3
%>

					<font face="Arial Black">Additional Studies</font>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
							<tr><td bgcolor="#dbdbdb" width="20%" align="center">Study <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="2%" align="center">At UW</td>
								<td bgcolor="#dbdbdb" width="18%" align="center">Study Date <font color="Red">*</font></td>
								<td bgcolor="#dbdbdb" width="60%" align="center">Findings</td>
								<td bgcolor="#dbdbdb" width="60%" align="center">MD Reviewed</td>
							</tr>




						<%Do While not objRS1.EOF%>
					
						<TR>
							<td align="center"  ><%=objRS1("Study")&", "& objRS1("Other")%>&nbsp;</td>
							<td align="center" ><input type=checkbox  <% If objRS1("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox1" NAME="Checkbox1"></td>			
							<td align="center"  ><%=objRS1("StudyDate")%>&nbsp;</td>
							<td height="50"  ><%If Len(objRS1("Findings"))>0 then response.write Replace(objRS1("Findings"),vbCrLf,"<BR>")%>&nbsp;</td>
                            <td height="50"  ><%If Len(objRS1("MDReviews"))>0 then response.write Replace(objRS1("MDReviews"),vbCrLf,"<BR>")%>&nbsp;</td>
						</TR>
					
							<%objRS1.MoveNext
						Loop

					objRS1.Close
					Set objRS1 = Nothing
				
					
		Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from AdditionalStudies where (ReferralID =" & Request.QueryString("Referral")&") and isnull(StudyDate,0)=0 Order by SortBy desc, StudyDate  DESC, Study", oConn, 1, 3
%>

					

						<%Do While not objRS1.EOF%>
					
						<TR>
							<td align="center"  ><%=objRS1("Study")&", "& objRS1("Other")%>&nbsp;</td>
							<td align="center" ><input type=checkbox  <% If objRS1("AtUW") Then Response.Write "CHECKED"%> ID="Checkbox3" NAME="Checkbox1"></td>			
							<td align="center" ><%=objRS1("StudyDate")%>&nbsp;</td>
							<td height="50" ><%If Len(objRS1("Findings"))>0 then response.write Replace(objRS1("Findings"),vbCrLf,"<BR>")%>&nbsp;</td>
                            <td height="50" ><%If Len(objRS1("MDReviews"))>0 then response.write Replace(objRS1("MDReviews"),vbCrLf,"<BR>")%>&nbsp;</td>
						</TR>
					
							<%objRS1.MoveNext
						Loop

					objRS1.Close
					Set objRS1 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing	%>

					</table>

				<%

					'Close and dereference database objects
						objRS.Close
						Set objRS = Nothing
						Set objParm = Nothing
						Set objCmd = Nothing
						oConn.Close
						Set oConn = Nothing%>

					</p>

	</body>

</html>
