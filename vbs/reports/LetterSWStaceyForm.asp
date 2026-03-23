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
		
				<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim strOpen
					Dim objCmd3
					Dim oConn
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
					Dim objRS4

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
					
					Set objRS = Server.CreateObject("ADODB.Recordset")
                    strOpen = "Select * from PatientDemographic"
                    strOpen = strOpen & " where PatientID='"&Request.QueryString("ID")&"' "
                    objRS.Open strOpen , Oconn, 1, 3
                    %>
					
					<center><font size=+2><b>UWMC Recovery Support Group<br />Attendance Verification Log</b></font></center>
					<br />
					<br />
					
					<center><table border=0 cellpadding="0" cellspacing="0" width="85%" ID="Table1">
					<tr>
					    <td width="70%"><u><%=objRS("Firstname")&" "&Left(objRS("Lastname"),1)&"."%></u>__________________</td>
					    <td width="30%">_______________________</td>
					</tr>
					<tr>
					    <td>Patient's First Name and Last Initial</td>
					    <td>Month and Year</td>
					</tr>
					</table>
					
					<br /><br />
				<center><table border=1 cellpadding="0" cellspacing="0" width="85%" ID="Table2">
						
						<tr>
						<td width="25%" bgcolor=black><b><font color=white>Date</font></b></td>
						<td width="25%" bgcolor=black><b><font color=white>Name of Group</td>
						<td width="25%" bgcolor=black><b><font color=white>Secretary's <br />Signature</td>
						<td width="25%" bgcolor=black><b><font color=white>Group's Topic</td>	
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						
						<tr>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						<td ><br /><br /><br /></td>
						</tr>
						</table>
											
				
					<br />
				    <br />
					<center><font size=+2><i>You should be attending at least TWO meetings per week.
					<br />This does <u>not</u> include any treatment groups.
					<br />Use one form per month. Please mail the ORIGINAL (not a 
					<br />copy or fax) by the 10th of the following month to:
					</font></i></center>
					
					<br />
					<br />
					<center><b>Stacey McCandlish, LICSW
					<br />UWMC Transplant Services
					<br />1959 NE Pacific Street, Box 356175
					<br />Seattle WA 98195-6175</b></center>
						
					<%'Close and dereference database objects
					objRS.Close
    				Set objRS = Nothing
	    			oConn.Close
					Set oConn = Nothing
			 %>

					</p>
	</body>

</html>

