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

				<td valign="top" width="597">

				<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim objParm3
					Dim oRS1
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
					%>

				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Select 2nd tier Unacceptable Antigens</b></font></td>
					</tr>
				</table>

<%If Request.Form("Action") = "Delete" and Len(Request.Form("txtAgValue"))>0 Then
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from HeartUnacceptableAgSecTier where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = '" & Request.QueryString("Antigen")&"') and (AgValue = '" & Request.Form("txtAgValue")&"') " , Oconn, 1, 3

				objRS1.Delete

				'Close and dereference database objects
				objRS1.Close
				Set objRS1 = Nothing


End IF%>
					<form action="deleteAntigenSec.asp?Referral=<%=Request.QueryString("Referral")%>&Antigen=<%=Request.QueryString("Antigen")%> " method=post name=frmDisplay>
					<input type="hidden" name="Action" value="Delete">
				<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from HeartUnacceptableAgSecTier where (ReferralID = " & Request.QueryString("Referral")&") and (AntigenType = '" & Request.QueryString("Antigen")&"')  ORDER BY cast(replace(replace(AgValue,'N',''),':','.') as float)", Oconn, 1, 3
						%>
						<select name=txtAgValue>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value='<%=objRS1("AgValue")%>' >
							<%=objRS1("AgValue")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
						</select>
				<p><input type=submit Value="Delete"></p>
				</Form>

	<%If Request.Form("Action") = "Delete" and Len(Request.Form("txtAgValue"))>0 Then Response.Redirect "organMatch.asp?Referral="&Request.QueryString("Referral")

				oConn.Close
				Set oConn = Nothing	%>


					</td>
			</tr>
		</table>
	</body>

</html>

