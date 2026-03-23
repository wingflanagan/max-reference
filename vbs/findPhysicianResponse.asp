<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			
			<tr>
				
				<td valign="top" width="597">

						<%Dim varLName
						Dim varFName
						Dim varU
						Dim oRS1
						Dim oRSNC
						Dim sqltext
						Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
						End Function
						varLName = newstr(Request.Form("LastName"))
						varFName = Request.Form("FirstName")
						%>
				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Response</b></font></td>
					</tr>
				</table>
					<br>
						<%Dim oConn
						Set oConn=Server.CreateObject("ADODB.connection")
						oConn.open Session("conn_max")



					' When Last name and First name are specified
					If Len(varFName) > 0 And Len(varLName) > 0 Then

						Set oRS1=Server.CreateObject("ADODB.recordset")
						sqltext="qAllPhysicians "
						sqltext=sqltext & " Where (LName LIKE '" & varLName & "%' ) AND (FName LIKE '" & varFName & "%') "

						oRS1.Open sqltext, oConn, 1, 3
						If oRS1.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Physicians <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>NPI # <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Specialty</TH><TH bgcolor=#dbdbdb>City</TH>"
						Do While not oRS1.EOF


							Response.Write "<TR><TD><a href=patient/physician.asp?ID=" & oRS1 ("PhysicianID") & _
									"> "& oRS1 ("LName") & ", "& oRS1 ("FName") & "&nbsp;</a></TD>"

							
							Response.Write "<TD>" & oRS1 ("NPI") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("Specialty") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("City") & "&nbsp;</TD>"

							oRS1.MoveNext


						Loop
						Response.Write "</Table>"

						End If
						oRS1.Close
						Set oRS1=Nothing


					' When only Last name is specified
					ElseIf Len(varFName) = 0 And Len(varLName) > 0 Then
						Dim oRS2
						Set oRS2=Server.CreateObject("ADODB.recordset")
						sqltext="qAllPhysicians "
						sqltext=sqltext & " Where LName LIKE '" & varLName & "%' "

						oRS2.Open sqltext, oConn, 1, 3
						If oRS2.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Physicians <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>NPI # <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Specialty</TH><TH bgcolor=#dbdbdb>City</TH>"
						Do While not oRS2.EOF

							Response.Write "<TR><TD><a href=patient/physician.asp?ID=" & oRS2 ("PhysicianID") & _
									"> "& oRS2 ("LName") & ", "& oRS2 ("FName") & "&nbsp;</a></TD>"
							
							Response.Write "<TD>" & oRS2 ("NPI") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS2 ("Specialty") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS2 ("City") & "&nbsp;</TD>"


							oRS2.MoveNext

						Loop
						Response.Write "</Table>"

						End If
						oRS2.Close
						Set oRS2=Nothing


					' When only First name is specified
					ElseIf Len(varFName) > 0 And Len(varLName) = 0 Then
						Dim oRS3
						Set oRS3=Server.CreateObject("ADODB.recordset")
						sqltext="qAllPhysicians "
						sqltext=sqltext & " Where FName LIKE '" & varFName & "%' "

						oRS3.Open sqltext, oConn, 1, 3
						If oRS3.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Physicians <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>NPI # <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Specialty</TH><TH bgcolor=#dbdbdb>City</TH>"
						Do While not oRS3.EOF


							Response.Write "<TR><TD><a href=patient/physician.asp?ID=" & oRS3 ("PhysicianID") & _
									"> "& oRS3 ("LName") & ", "& oRS3 ("FName") & "&nbsp;</a></TD>"
							
							Response.Write "<TD>" & oRS3 ("NPI") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS3 ("Specialty") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS3 ("City") & "&nbsp;</TD>"


							oRS3.MoveNext

						Loop
						Response.Write "</Table>"

						End If
						oRS3.Close
						Set oRS3=Nothing
					End If

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

						oConn.Close
						Set oConn=nothing
					If FullAccess then%>
					<p>Add a <a href="patient/addPhysician.asp">new physician</a> </p>
					<%End IF%>
					</td>
			</tr>
		</table>
	</body>

</html>

