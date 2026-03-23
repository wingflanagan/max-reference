<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS1bis
					Dim fuDt
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim tatyana
					Dim conn_tatyana
					Dim MindRS
					Dim adVarChar
                    Dim adDate
					Dim istep
					Dim jstep
					Dim DateOfTx
					Dim maxlabdate
					Dim maxlabsdate
					Dim MindRS1
					Dim MyMail
					DIm objRSTest
					Dim UserRS
					Dim MRN
					Dim result
					Dim objRS5
					Dim sql
					Dim apptDt
					Dim maxcollectdate
					Dim previousMeds
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Server.ScriptTimeout = 180

					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



					%>


				<td valign="top" width="597">




			<%adCmdText = 1



			
			'Display all patients to review
			
			

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of Transplant Patients and COVID-19 Antibody Test</b></font></td>
					</tr>
			</table>

			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")

			objRS1.Open "Select * from max_adm.listIDTreatedCovid  order by  FirstPosDate,FUDate  " , oConn, 1, 3
          
				%>
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">

				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Organ</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Status</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Covid PCR POS</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Due Date (+28 days)</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">COVID Ab</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Comments</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Research</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Done</font></th>
			<%If not objRS1.EOF  then

				Do While not objRS1.EOF


				%>
				<tr><td align="center" width="14%">
				    <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<a  href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%elseif objRS1("Organ")="Heart" then %>
					<a href=<%=Session("max2Url")%>Heart/default.aspx?tab=demog&page=vbs/Heart/patient/demographic.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%else %>
					<a  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%end if %>
				
				    <td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%if objRS1("Organ") = "Lung"  then response.write objRS1("LungPatientStatus") else if objRS1("Organ") = "Heart"  then response.write objRS1("HeartPatientStatus") else response.write objRS1("PatientStatus")%></font>&nbsp;</td>
					<td align="center" width="14%"><font size="-2"><%=objRS1("FirstPosDate")%></font>&nbsp;</td>
					
					<td align="center" width="14%"><font size="-2"><%=objRS1("DueDate")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("FUDate")&"<br> "&objRS1("FUResult")%></font>&nbsp;</td>
					
					<td align="center"><font size="-2"><%=objRS1("Comments")%></td>
					<td align="center" ><input type=checkbox <% If objRS1("Research") Then Response.Write "CHECKED"%>></td>
					
					<td align="center" ><input type=checkbox  <% If objRS1("Done") Then Response.Write "CHECKED"%>><br />by: <%=objRS1("DoneBy")  %></td>
				</tr>
				<%objRS1.MoveNext


				Loop%>


			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>

					
                 
					<%


					oConn.Close
					Set oConn = Nothing

					

					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>
