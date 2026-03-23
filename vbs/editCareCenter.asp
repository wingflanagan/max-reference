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

					Dim objRS
					Dim strInsert
					Dim strValues
					Dim strSQL
					Dim objCmd
					Dim adCmdText
					Dim blnFirstParameter
					Dim oConn
					Dim objRS3
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

                    Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

' ***************************************************************************************************************
' *  If a new physician is added from addPhysician.asp file, display the form to be updated
' ***************************************************************************************************************


		If Request.Form("Action") = "AddNew" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strInsert = "Insert into careCenters (CenterType, CenterName"
					strValues = "Values ('" &CStr(newstr(Request.Form("txtCenterType"))) & _
								"','" &CStr(newstr(Request.Form("txtCenterName") ))&"'"

					strInsert = strInsert & ", Address"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
                    
                    strInsert = strInsert & ", City"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
                       
				    strInsert = strInsert & ", State"
					strValues = strValues &", '"& Cstr(Request.Form("txtState")) & "'"
                    
                    strInsert = strInsert & ", Zip"
					strValues = strValues &", '"& Cstr(Request.Form("txtZip")) & "'"
                
                    strInsert = strInsert & ", MainPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtMainPhone")) & "'"
                    
                    strInsert = strInsert & ", MainFax"
					strValues = strValues &", '"& Cstr(Request.Form("txtMainFax")) & "'"
					
					strInsert = strInsert & ", RadiologyFilePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtRadiologyFilePhone")) & "'"
                    
                    strInsert = strInsert & ", RadiologyFileFax"
					strValues = strValues &", '"& Cstr(Request.Form("txtRadiologyFileFax")) & "'"
					
					strInsert = strInsert & ", PathFilePhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtPathFilePhone")) & "'"
                    
                    strInsert = strInsert & ", PathFileFax"
					strValues = strValues &", '"& Cstr(Request.Form("txtPathFileFax")) & "'"
                    
                    strInsert = strInsert & ", MedicalRecordPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtMedicalRecordPhone")) & "'"
                    
                    strInsert = strInsert & ", MedicalRecordFax"
					strValues = strValues &", '"& Cstr(Request.Form("txtMedicalRecordFax")) & "'"
                    
                    strInsert = strInsert & ", LabPhone"
					strValues = strValues &", '"& Cstr(Request.Form("txtLabPhone")) & "'"
                    
                    strInsert = strInsert & ", LabFax"
					strValues = strValues &", '"& Cstr(Request.Form("txtLabFax")) & "'"
                    
                    strInsert = strInsert & ", Comments"
					strValues = strValues &", '"& Cstr(newstr(Request.Form("txtComments"))) & "'"
                    	

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					Dim maxnum
					'Get autonumber field value of record just inserted
					strSQL="SELECT Max(CenterID) AS maxnum FROM careCenters"
					Set objRS3 = oConn.Execute(strSQL)
					maxnum = objRS3("maxnum").Value

					'Close and dereference database objects
					Set objCmd = Nothing

					objRS3.Close
					Set objRS3=Nothing

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from careCenters Where CenterID =" &maxnum&" "
					'Open the recordset getting the center details
					objRS.Open strSQL, oConn, 1, 3
				
					


Else
		' ***************************************************************************************************************
		' *  If an update center was requested  display the form to be updated
		' ***************************************************************************************************************
		If Request.Form("Action") = "Update" Then
					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					strSQL = "UPDATE CareCenters SET"

					'Add the value to the SQL string
					strSQL = strSQL & " CenterType = '"& Cstr(Request.Form("txtCenterType")) & "'"
					strSQL = strSQL & ", CenterName = '"& Cstr(newstr(Request.Form("txtCenterName"))) & "'"
					strSQL = strSQL & ", Address = '"& Cstr(newstr(Request.Form("txtAddress"))) & "'"
					strSQL = strSQL & ", City = '"& Cstr(newstr(Request.Form("txtCity"))) & "'"
					strSQL = strSQL & ", State = '"& Cstr(Request.Form("txtState")) & "'"
					strSQL = strSQL & ", Zip = '"& Cstr(Request.Form("txtZip")) & "'"
					strSQL = strSQL & ", MainPhone = '"& Cstr(Request.Form("txtMainPhone")) & "'"
					strSQL = strSQL & ", MainFax = '"& Cstr(Request.Form("txtMainFax")) & "'"
					strSQL = strSQL & ", RadiologyFilePhone = '"& Cstr(Request.Form("txtRadiologyFilePhone")) & "'"
					strSQL = strSQL & ", RadiologyFileFax = '"& Cstr(Request.Form("txtRadiologyFileFax")) & "'"
					strSQL = strSQL & ", PathFilePhone = '"& Cstr(Request.Form("txtPathFilePhone")) & "'"
					strSQL = strSQL & ", PathFileFax = '"& Cstr(Request.Form("txtPathFileFax")) & "'"
					strSQL = strSQL & ", MedicalRecordPhone = '"& Cstr(Request.Form("txtMedicalRecordPhone")) & "'"
					strSQL = strSQL & ", MedicalRecordFax = '"& Cstr(Request.Form("txtMedicalRecordFax")) & "'"
					strSQL = strSQL & ", LabPhone = '"& Cstr(Request.Form("txtLabPhone")) & "'"
					strSQL = strSQL & ", LabFax = '"& Cstr(Request.Form("txtLabFax")) & "'"
					strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"))) & "'"

					'Set the Where clause
					strSQL = strSQL & " Where CenterID =" & Request.QueryString("ID") &" "

					

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strSQL
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute

					'Close and dereference database objects
					Set objCmd = Nothing
					
		End If			

					'Set the SQL string
					Set objRS= Server.CreateObject("ADODB.recordset")
					strSQL = "Select * from careCenters Where CenterID =" & Request.QueryString("ID") &" "
					'Open the recordset getting the center details
					objRS.Open strSQL, oConn, 1, 3
					
End If		
' ***************************************************************************************************************
' *  display the form to be updated
' ***************************************************************************************************************

					%>
					<p>Care Center Information</p>
					<form action="editCareCenter.asp?ID=<%=objRS("CenterID")%>" method="post" name="frmUpdate">
					<Input type="hidden" name="Action" value="Update">

					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Center Type <font color="Red">*</font></td>
							<td bgcolor="#dbdbdb" colspan="3">Center Name <font color="Red">*</font></td>
							
						</tr>
						<tr>
							<td ><Select name=txtCenterType >
											<Option <% If objRS("CenterType")="Dialysis Center" Then Response.Write "Selected"%>>Dialysis Center
											<Option <% If objRS("CenterType")="Hospice" Then Response.Write "Selected"%>>Hospice
											<Option <% If objRS("CenterType")="Hospital" Then Response.Write "Selected"%>>Hospital
											<Option <% If objRS("CenterType")="Imaging Center" Then Response.Write "Selected"%>>Imaging Center
											<Option <% If objRS("CenterType")="Laboratory" Then Response.Write "Selected"%>>Laboratory
											<Option <% If objRS("CenterType")="Pharmacy" Then Response.Write "Selected"%>>Pharmacy
											<Option <% If objRS("CenterType")="Skilled Care" Then Response.Write "Selected"%>>Skilled Care
											<Option <% If objRS("CenterType")="Other" Then Response.Write "Selected"%>>Other
											
											</Select></td>
							<td colspan="3"><input type=text name=txtCenterName size=75 maxlength=255 value="<%=objRS("CenterName")%>"></td>
							
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="4">Address</td>
							
						</tr>
						<tr>
							<td colspan="4"><input type=text name=txtAddress size=100  maxlength=255 value="<%=objRS("Address")%>"></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td bgcolor="#dbdbdb" >State</td>
							<td bgcolor="#dbdbdb" >Zip</td>

						</tr>
						
						<tr>
							<td colspan="2"><input type=text name=txtCity size=44  maxlength=255 value="<%=objRS("City")%>"></td>
							<td ><input type=text name=txtState size=22 maxlength=50 value="<%=objRS("State")%>"></td>
							<td ><input type=text name=txtZip size=22 maxlength=50 value="<%=objRS("Zip")%>"></td>
							
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Main Phone</td>
							<td  bgcolor="#dbdbdb">Main Fax</td>
							<td bgcolor="#dbdbdb">Medical Rec. Phone</td>
							<td  bgcolor="#dbdbdb">Medical Rec. Fax</td>
						</tr>
						<tr>
							<td ><input type=text name=txtMainPhone size=22 maxlength=50 value="<%=objRS("MainPhone")%>"></td>
							<td ><input type=text name=txtMainFax size=22 maxlength=50 value="<%=objRS("MainFax")%>"></td>
							<td ><input type=text name=txtMedicalRecordPhone size=22 maxlength=50 value="<%=objRS("MedicalRecordPhone")%>"></td>
							<td ><input type=text name=txtMedicalRecordFax size=22 maxlength=50 value="<%=objRS("MedicalRecordFax")%>"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Radiology File Room Phone</td>
							<td  bgcolor="#dbdbdb">Radiology File Room Fax</td>
							<td bgcolor="#dbdbdb">Pathology File Room Phone</td>
							<td  bgcolor="#dbdbdb">Pathology File Room Fax</td>
						</tr>
						<tr>
							<td ><input type=text name=txtRadiologyFilePhone size=22 maxlength=50 value="<%=objRS("RadiologyFilePhone")%>"></td>
							<td ><input type=text name=txtRadiologyFileFax size=22 maxlength=50 value="<%=objRS("RadiologyFileFax")%>"></td>
							<td ><input type=text name=txtPathFilePhone size=22 maxlength=50 value="<%=objRS("PathFilePhone")%>"></td>
							<td ><input type=text name=txtPathFileFax size=22 maxlength=50 value="<%=objRS("PathFileFax")%>"></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Lab Phone</td>
							<td  bgcolor="#dbdbdb">Lab Fax</td>
							<td bgcolor="#dbdbdb"></td>
							<td  bgcolor="#dbdbdb"></td>
						</tr>
						<tr>
							<td ><input type=text name=txtLabPhone size=22 maxlength=50 value="<%=objRS("LabPhone")%>"></td>
							<td ><input type=text name=txtLabFax size=22 maxlength=50 value="<%=objRS("LabFax")%>"></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="6">Comments</td>

						</tr>
						<tr>
							<td colspan="6"><textarea rows=3 cols=80 name=txtComments><%=objRS("Comments")%></textarea> </td>
						</tr>
						
						
						
				</table>

				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

					If FullAccess then%>

					<p height=60><Input type=submit name=btnSubmit value=Submit>
								<Input Type="reset" Value="Reset">
						</p>
					<%End If%>
					</Form>
					
                    <form target="report"  action="reports/LetterFaxCareCenter.asp?ID=<%=objRS("CenterID")%>" method="post" name="frmUpdate">
					
                    Cover FAX to: <Select name="txtNumber" >
											<Option >Main
											<Option>Medical Rec.
											<Option >Pathology File Room
											<Option >Radiology File Room
											</Select>
					<Input type=submit name=btnSubmit value=Preview></form>						

					<%
					'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
			        oConn.Close
					Set oConn = Nothing%>
					</p>
					</td>
			</tr>
		</table>
	</body>

</html>

