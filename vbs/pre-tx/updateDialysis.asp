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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					%>

				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Update Dialysis Center</b></font></td>
					</tr>
				</table>
					<form action="updateDialysis.asp" method=post name=frmDisplay>
					<input type="hidden" name="Action" value="Select">
					<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from DialysisCenters order by ShortName", Oconn, 1, 3
								%>
							<select name=txtDialysisCenter>
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value='<%=objRS1("CenterID")%>' >
							<%=objRS1("ShortName")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing%>
					<p><Input  Type="submit" Value="Submit"></p>
					</Form>
		<% If Request.Form("Action") = "Select" and Len(Request.Form ("txtDialysisCenter"))>0 Then

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from DialysisCenters Where CenterID ='"& Request.Form ("txtDialysisCenter") &"' "
					'Open the recordset getting the center details
					objRS.Open strSQL, oConn, 1, 3%>
					<p>Dialysis Center Information</p>
					<form action="updateDialysis.asp" method="post" name="frmUpdate">
					<Input type="hidden" name="Actionbis" value="UpdateCenter">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="50%">Center <font color="Red">*</font></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb">Provider# </td>
							<td bgcolor="#dbdbdb" >ESRD Network </td>
						</tr>
						<tr>
							<td ><input type=text name="txtCenter" size=50 maxlength=250
									value='<%=objRS("Center")%>'></td>
							<td ></td>
							<td ><input type=text name="txtProvider#" size=20 maxlength=50
									value='<%=objRS("Provider#")%>'></td>
							<td ><input type=text name="txtESRDNetwork" size=20 maxlength=50
									value='<%=objRS("ESRDNetwork")%>'></td>

						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address</td>

						</tr>
						<tr>
							<td colspan="4"><input type=text name="txtAddress" size=80 maxlength=250
									value='<%=objRS("Address")%>'></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb">City</td>
							<td ></td>
							<td  bgcolor="#dbdbdb"  width="18%">State</td>
							<td  bgcolor="#dbdbdb"  width="18%">Zip/Postal Code</td>

						</tr>
						<tr>
							<td ><input type=text name=txtCity size=40 maxlength=50
									value='<%=objRS("City")%>'></td>
							<td ></td>
							<td ><input type=text name=txtState size=13 maxlength=50
									value='<%=objRS("State")%>'></td>
							<td ><input type=text name=txtZip size=13 maxlength=10
									value='<%=objRS("Zip")%>'></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Phone</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td ></td>
						</tr>
						<tr>
							<td ><input type=text name=txtPhone size=22 maxlength=17
									value='<%=objRS("Phone")%>'></td>
							<td ></td>
							<td ><input type=text name="txtFax" size=13 maxlength=17
									value='<%=objRS("Fax")%>'></td>
							<td ></td>
						</tr>
                        <tr>
							<td bgcolor="#dbdbdb">Comments</td>
							<td ></td>
							<td  ></td>
							<td ></td>
						</tr>
						<tr>
							<td ><input type=text name=txtComments size=50 maxlength=1000
									value='<%=objRS("Comments")%>'></td>
							<td ></td>
							<td ></td>
							<td ></td>
						</tr>
				</table>


					<p height=60><Input type=submit name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
									<input type="hidden" name="CenterID" value='<%=objRS("CenterID")%>'>
						</p>

					</Form>

					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing

		end If
	If Request.Form("Actionbis") = "UpdateCenter" Then
			'Set required variables
					adCmdText = 1
				'Start building the SQL1 string to update insurance table
						strSQL1 = "UPDATE DialysisCenters SET "

						'Add the value to the SQL string
						strSQL1 = strSQL1 & " Center = '"& Cstr(Request.Form("txtCenter"))&"'"
						strSQL1 = strSQL1 & ", ESRDNetwork = '"& Cstr(Request.Form("txtESRDNetwork"))&"'"
						strSQL1 = strSQL1 & ", Provider# = '"& Cstr(Request.Form("txtProvider#"))&"'"
						strSQL1 = strSQL1 & ", Address = '"& Cstr(Request.Form("txtAddress"))&"'"
						strSQL1 = strSQL1 & ", City = '"& Cstr(Request.Form("txtCity"))&"'"
						strSQL1 = strSQL1 & ", State = '"& Cstr(Request.Form("txtState"))&"'"
						strSQL1 = strSQL1 & ", Zip = '"& Cstr(Request.Form("txtZip"))&"'"
						strSQL1 = strSQL1 & ", Phone = '"& Cstr(Request.Form("txtPhone"))&"'"
						strSQL1 = strSQL1 & ", Fax = '"& Cstr(Request.Form("txtFax"))&"'"
						strSQL1 = strSQL1 & ", Comments = '"& Cstr(newstr(Request.Form("txtComments")))&"'"

						'Set the Where clause
						strSQL1 = strSQL1 & " Where (CenterID ='" & Request.Form("CenterID")&"') "

						'Create the command object
						Set objCmd3 = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd3.ActiveConnection = oConn
						objCmd3.CommandText = strSQL1
						objCmd3.CommandType = adCmdText

						'Execute the command
						objCmd3.Execute

						'Close and dereference database objects
						Set objCmd3 = Nothing

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from DialysisCenters Where CenterID ='"& Request.Form ("CenterID") &"' "
					'Open the recordset getting the center details
					objRS.Open strSQL, oConn, 1, 3%>
					<p>Dialysis Center Information</p>
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" width="50%">Center <font color="Red">*</font></td>
							<td width="1%"></td>
							<td bgcolor="#dbdbdb" >Provider#</td>
							<td bgcolor="#dbdbdb" >ESRD Network</td>

						</tr>
						<tr>
							<td ><%=objRS("Center")%></td>
							<td ></td>
							<td ><%=objRS("Provider#")%></td>
							<td ><%=objRS("ESRDNetwork")%></td>

						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address</td>

						</tr>
						<tr>
							<td colspan="4"><%=objRS("Address")%></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb">City</td>
							<td ></td>
							<td  bgcolor="#dbdbdb"  width="18%">State</td>
							<td  bgcolor="#dbdbdb"  width="18%">Zip/Postal Code</td>

						</tr>
						<tr>
							<td ><%=objRS("City")%></td>
							<td ></td>
							<td ><%=objRS("State")%></td>
							<td ><%=objRS("Zip")%></td>

						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Phone</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td ></td>
						</tr>
						<tr>
							<td ><%=objRS("Phone")%></td>
							<td ></td>
							<td ><%=objRS("Fax")%></td>
							<td ></td>
						</tr>
                         <tr>
							<td bgcolor="#dbdbdb">Comments</td>
							<td ></td>
							<td  ></td>
							<td ></td>
						</tr>
						<tr>
							<td ><%=objRS("Comments")%></td>
							<td ></td>
							<td ></td>
							<td ></td>
						</tr>
				</table>

				<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
		End If




				oConn.Close
					Set oConn = Nothing	%>


					</td>
			</tr>
		</table>
	</body>

</html>

