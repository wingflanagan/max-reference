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

						<%Dim varCName
						Dim varCType
						Dim varCity
						Dim varU
						Dim oRS1
						Dim oRSNC
						Dim sqltext
						Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
						End Function
						varCName = newstr(Request.Form("txtCenterName"))
						varCType = Request.Form("txtCenterType")
						varCity = newstr(Request.Form("txtCity"))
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
					If Len(varCType) > 0 And Len(varCName) > 0 And Len(varCity) > 0 Then

						Set oRS1=Server.CreateObject("ADODB.recordset")
						sqltext="careCenters "
						sqltext=sqltext & " Where (CenterName LIKE '%" & varCName & "%' ) AND (CenterType LIKE '" & varCType & "') AND (City LIKE '%" & varCity & "%' ) Order by CenterType, CenterName"

						oRS1.Open sqltext, oConn, 1, 3
						If oRS1.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Center Type <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Center Name <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>City</TH><TH bgcolor=#dbdbdb>Main Phone</TH>"
						Do While not oRS1.EOF


							Response.Write "<TR><TD>" & oRS1 ("CenterType") & "&nbsp;</TD>"
							Response.Write "<TD><a href=editCareCenter.asp?ID=" & oRS1 ("CenterID") & _
									"> "& oRS1 ("CenterName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS1 ("City") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("MainPhone") & "&nbsp;</TD></TR>"

							oRS1.MoveNext


						Loop
						Response.Write "</Table>"

						End If
						oRS1.Close
						Set oRS1=Nothing
            
                    ElseIf Len(varCType) > 0 And Len(varCName) > 0  Then

						Set oRS1=Server.CreateObject("ADODB.recordset")
						sqltext="careCenters "
						sqltext=sqltext & " Where (CenterName LIKE '%" & varCName & "%' ) AND (CenterType LIKE '" & varCType & "%') Order by CenterType, CenterName"

						oRS1.Open sqltext, oConn, 1, 3
						If oRS1.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Center Type <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Center Name <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>City</TH><TH bgcolor=#dbdbdb>Main Phone</TH>"
						Do While not oRS1.EOF


							Response.Write "<TR><TD>" & oRS1 ("CenterType") & "&nbsp;</TD>"
							Response.Write "<TD><a href=editCareCenter.asp?ID=" & oRS1 ("CenterID") & _
									"> "& oRS1 ("CenterName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS1 ("City") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("MainPhone") & "&nbsp;</TD></TR>"

							oRS1.MoveNext


						Loop
						Response.Write "</Table>"

						End If
						oRS1.Close
						Set oRS1=Nothing
						
				ElseIf Len(varCType) > 0 And Len(varCity) > 0  Then

						Set oRS1=Server.CreateObject("ADODB.recordset")
						sqltext="careCenters "
						sqltext=sqltext & " Where (City LIKE '%" & varCity & "%' ) AND (CenterType LIKE '" & varCType & "%') Order by CenterType, CenterName"

						oRS1.Open sqltext, oConn, 1, 3
						If oRS1.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Center Type <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Center Name <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>City</TH><TH bgcolor=#dbdbdb>Main Phone</TH>"
						Do While not oRS1.EOF


							Response.Write "<TR><TD>" & oRS1 ("CenterType") & "&nbsp;</TD>"
							Response.Write "<TD><a href=editCareCenter.asp?ID=" & oRS1 ("CenterID") & _
									"> "& oRS1 ("CenterName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS1 ("City") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("MainPhone") & "&nbsp;</TD></TR>"

							oRS1.MoveNext


						Loop
						Response.Write "</Table>"

						End If
						oRS1.Close
						Set oRS1=Nothing
						
					ElseIf Len(varCName) > 0 And Len(varCity) > 0  Then

						Set oRS1=Server.CreateObject("ADODB.recordset")
						sqltext="careCenters "
						sqltext=sqltext & " Where (City LIKE '%" & varCity & "%' ) AND (CenterName LIKE '%" & varCName & "%') Order by CenterType, CenterName"

						oRS1.Open sqltext, oConn, 1, 3
						If oRS1.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Center Type <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Center Name <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>City</TH><TH bgcolor=#dbdbdb>Main Phone</TH>"
						Do While not oRS1.EOF


							Response.Write "<TR><TD>" & oRS1 ("CenterType") & "&nbsp;</TD>"
							Response.Write "<TD><a href=editCareCenter.asp?ID=" & oRS1 ("CenterID") & _
									"> "& oRS1 ("CenterName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS1 ("City") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS1 ("MainPhone") & "&nbsp;</TD></TR>"

							oRS1.MoveNext


						Loop
						Response.Write "</Table>"

						End If
						oRS1.Close
						Set oRS1=Nothing	

					' When only Last name is specified
					ElseIf  Len(varCName) > 0 Then
						Dim oRS2
						Set oRS2=Server.CreateObject("ADODB.recordset")
						sqltext="careCenters "
						sqltext=sqltext & " Where CenterName LIKE '%" & varCName & "%' Order by CenterType, CenterName "

						oRS2.Open sqltext, oConn, 1, 3
						If oRS2.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Center Type <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Center Name <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>City</TH><TH bgcolor=#dbdbdb>Main Phone</TH>"
						Do While not oRS2.EOF

							Response.Write "<TR><TD>" & oRS2 ("CenterType") & "&nbsp;</TD>"
							Response.Write "<TD><a href=editCareCenter.asp?ID=" & oRS2 ("CenterID") & _
									"> "& oRS2 ("CenterName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS2 ("City") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS2 ("MainPhone") & "&nbsp;</TD></TR>"


							oRS2.MoveNext

						Loop
						Response.Write "</Table>"

						End If
						oRS2.Close
						Set oRS2=Nothing


					' When only First name is specified
					ElseIf Len(varCType) > 0 Then
						Dim oRS3
						Set oRS3=Server.CreateObject("ADODB.recordset")
						sqltext="careCenters "
						sqltext=sqltext & " Where CenterType LIKE '" & varCType & "' order by CenterType, CenterName"

						oRS3.Open sqltext, oConn, 1, 3
						If oRS3.EOF then
							Response.Write "<FONT COLOR=red> No records were returned as a result of your search </FONT>"
						Else


						Response.Write "<Table Border=1>"
						Response.Write "<TH bgcolor=#dbdbdb>Center Type <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>Center Name <font color=Red>*</font></TH><TH bgcolor=#dbdbdb>City</TH><TH bgcolor=#dbdbdb>Main Phone</TH>"
						Do While not oRS3.EOF

							Response.Write "<TR><TD>" & oRS3 ("CenterType") & "&nbsp;</TD>"
							Response.Write "<TD><a href=editCareCenter.asp?ID=" & oRS3 ("CenterID") & _
									"> "& oRS3 ("CenterName") & "&nbsp;</a></TD>"
							Response.Write "<TD>" & oRS3 ("City") & "&nbsp;</TD>"
							Response.Write "<TD>" & oRS3 ("MainPhone") & "&nbsp;</TD></TR>"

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
					<hr>
					<p>Add a New Care Center<br>
					<form action="editCareCenter.asp?ID=<%=Request.QueryString ("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="Action" value="AddNew">
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Center Type <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" colspan="3">Center Name <font color="Red">*</font></td>
							
						</tr>
						<tr>
							<td ><Select name=txtCenterType >
											<Option>Hospital
											<Option>Hospice
											<Option>Dialysis Center
											<Option>Imaging Center
											<Option>Laboratory
											<Option>Pharmacy
											<option>Skilled Care
											<option>Other
											</Select></td>
							<td colspan="3"><input type=text name=txtCenterName size=75 maxlength=255></td>
							
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address</td>
							
						</tr>
						<tr>
							<td colspan="4"><input type=text name=txtAddress size=100  maxlength=255></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td bgcolor="#dbdbdb" >State</td>
							<td bgcolor="#dbdbdb" >Zip</td>

						</tr>
						
						<tr>
							<td colspan="2"><input type=text name=txtCity size=44  maxlength=255></td>
							<td ><input type=text name=txtState size=22 maxlength=50></td>
							<td ><input type=text name=txtZip size=22 maxlength=50></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Main Phone</td>
							<td  bgcolor="#dbdbdb">Main Fax</td>
							<td bgcolor="#dbdbdb">Medical Rec. Phone</td>
							<td  bgcolor="#dbdbdb">Medical Rec. Fax</td>
						</tr>
						<tr>
							<td ><input type=text name=txtMainPhone size=22 maxlength=50></td>
							<td ><input type=text name=txtMainFax size=22 maxlength=50></td>
							<td ><input type=text name=txtMedicalRecordPhone size=22 maxlength=50></td>
							<td ><input type=text name=txtMedicalRecordFax size=22 maxlength=50></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Radiology File Room Phone</td>
							<td  bgcolor="#dbdbdb">Radiology File Room Fax</td>
							<td bgcolor="#dbdbdb">Pathology File Room Phone</td>
							<td  bgcolor="#dbdbdb">Pathology File Room Fax</td>
						</tr>
						<tr>
							<td ><input type=text name=txtRadiologyFilePhone size=22 maxlength=50></td>
							<td ><input type=text name=txtRadiologyFileFax size=22 maxlength=50></td>
							<td ><input type=text name=txtPathFilePhone size=22 maxlength=50></td>
							<td ><input type=text name=txtPathFileFax size=22 maxlength=50></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Lab Phone</td>
							<td  bgcolor="#dbdbdb">Lab Fax</td>
							<td bgcolor="#dbdbdb"></td>
							<td  bgcolor="#dbdbdb"></td>
						</tr>
						<tr>
							<td ><input type=text name=txtLabPhone size=22 maxlength=50></td>
							<td ><input type=text name=txtLabFax size=22 maxlength=50></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="6">Comments</td>

						</tr>
						<tr>
							<td colspan="6"><textarea rows=3 cols=80 name=txtComments></textarea> </td>
						</tr>
				</table>
					<hr color="#191995">
					</p>
					<p height="60"><input type="submit" name="btnSubmit" value="Submit">
								<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")%>'>
								<input type="reset" value="Reset"></p>
					<p>
					</form>
					<%End IF%>
					</td>
			</tr>
		</table>
	</body>

</html>

