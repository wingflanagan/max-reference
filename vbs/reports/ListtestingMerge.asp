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
					Dim objCmd3
					Dim iadd
					Dim conn_mind
					Dim objRS2
					Dim objRS4
					Dim objRS3
					Dim oConn
					Dim oRSNC
					Dim sqltext
					Dim ofield
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim maxdate
					Dim	maxValue 
					
					maxdate = ""
					maxValue = ""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


	Set objRS1 =  Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select  * from qtestingmerge where patientID=" &Request.QueryString("ID")&" ORDER BY ReferralDate DESC ", Oconn, 1, 3
	
	Set oRSNC=Server.CreateObject("ADODB.recordset")
			sqltext="select * from qNurseEmail Where PatientID="&Request.QueryString("ID")&" order by ReferralDate desc"
				oRSNC.Open sqltext, oConn, 1, 3
				
	Set conn_mind = Server.CreateObject("ADODB.Connection")
		conn_mind.Open Session("conn_mind")
		
	Set objRS2 = conn_mind.Execute("SELECT code=trim(test_mcode), LabValue=result, LabDate=collect_dttm FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('CRE') and (pat_no = 'U"&Left(objRS1("HospitalNum"),1)&Mid(objRS1("HospitalNum"),3,2)&Mid(objRS1("HospitalNum"),6,2)&Right(objRS1("HospitalNum"),2)&"')  order by LabDate desc")
	Set objRS3 = Server.CreateObject("ADODB.Recordset")
	objRS3.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabNum='7' order by LabDate desc" , oConn, 1, 3
	If not objRS3.EOF and not objRS2.EOF then
			If objRS2("Labdate") > objRS3("labdate") then
			maxdate = objRS2("Labdate")
			maxValue = objRS2("LabValue")
			Else
			maxdate = objRS3("labdate")
			maxValue = objRS3("LabValue")
			End IF
		elseif not objRS3.EOF then
		maxdate = objRS3("labdate")
		maxValue = objRS3("LabValue")
		Elseif not objRS2.EOF then
		maxdate =objRS2("Labdate")
		maxValue = objRS2("LabValue")
		End If	%>
				

		<table border=1 cellpadding="0" cellspacing="0" width="100%">
<%For each ofield in objRS1.Fields%>
<th><%=ofield.name%></th>
<%next%>

<th>SW</th>
<%If not objRS1.EOF then
Response.write "<tr>"
For iadd=0 to 10
Response.write "<td>"&objRS1.Fields(iadd).Value& "&nbsp;</td>"
next

Response.Write "<TD>" & maxdate& "&nbsp;</TD>"
Response.Write "<TD>" & maxValue& "&nbsp;</TD>"


For iadd=13 to 21
Response.write "<td>"&objRS1.Fields(iadd).Value& "&nbsp;</td>"
next
If not oRSNC.EOF then
Response.Write "<TD>" & oRSNC("SocialWorker")& "&nbsp;</TD>"
End if
Response.write "</tr>"
End If%>

</table>

				
				<%oRSNC.Close
						Set oRSNC=Nothing
				
					objRS1.Close
					Set objRS1 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
