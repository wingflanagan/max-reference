<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<script language="javascript">
	function DropDownChanged(objValue,objId) {
  		if (objValue == "Other") {
    		document.getElementById(objId).style.display = "block";
  		}
  		else {
    		document.getElementById(objId).style.display = "none";
  		}
	}
	</script>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

				<td valign="top" width="597">

					<%
					Dim oConn
					Dim objRS
					Dim objCmd
					Dim objParm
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
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("ID")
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
					<%objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					oConn.Close
					Set oConn = Nothing%>
					<p> Add a new emergency contact for the patient
					<br>
					<form action="emergency.asp?ID=<%=Request.Form("ID")%>" method="post" name="frmAdd">
					<input type="hidden" name="Action" value="Add">
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" >Last Name <font color="Red">*</font></td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">First Name <font color="Red">*</font></td>
							<td ></td>
							<td bgcolor="#dbdbdb">Middle Name</td>
						</tr>
						<tr>
							<td ><input type=text name=txtLName size=30 maxlength=50></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtFName size=30 maxlength=50></td>
							<td></td>
							<td ><input type=text name=txtMName size=16 maxlength=50></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb">Relationship to Patient</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Address</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Home Phone</td>
						</tr>
						<tr>
							<td ><Select name=txtRelation onchange="DropDownChanged(this.value,'Other')">
											<Option>
											<Option>Mother
											<Option>Father
											<Option>Daughter
											<Option>Son
											<Option>Brother
											<Option>Sister
											<Option>Husband
											<Option>Wife
											<Option>Friend
											<Option>Self
											<Option>Significant Other
											<Option>Other
											</Select><br>
											<div id='Other' style='display:none'>
											<input type=text name="txtRelationOther" maxlength=50 size=25>
											</div></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtAddress size=30 maxlength=250></td>
							<td ></td>
							<td><input type=text name=txtHPhone size=16 maxlength=17></td>
						</tr>
				  		<tr>
							<td bgcolor="#dbdbdb">Comments</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">City</td>
							<td ></td>
							<td bgcolor="#dbdbdb">Work Phone</td>
						</tr>

						<tr>
							<td rowspan="2"><textarea rows=2 cols=25 name=txtComments></textarea></td>
							<td ></td>
							<td colspan="2"><input type=text name=txtCity maxlength=50 size=30></td>
							<td></td>
							<td><input type=text name=txtWPhone maxlength=23 size=16></td>
						</tr>
						<tr>
							<td ></td>
							<td  bgcolor="#dbdbdb">State</td>
							<td  bgcolor="#dbdbdb">Zip/Postal Code</td>
							<td ></td>
							<td  bgcolor="#dbdbdb">Cell Phone</td>
						</tr>
						<tr>
							<td width="39%"></td>
							<td width="2%"></td>
							<td width="19%"><input type=text name=txtState maxlength=50 size=14></td>
							<td width="19%"><input type=text name=txtZip maxlength=10 size=14></td>
							<td width="2%"></td>
							<td width="19%"><input type=text name=txtOPhone size=16 maxlength=17></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" >Priority Order</td>
							<td></td>
							<td bgcolor="#dbdbdb" colspan="2">Country</td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td ><input type=text name=txtPriorityNumber size=5></td>
							<td></td>
							<td colspan="2"><input type=text name=txtCountry size=30 value=US maxlength=50></td>
							<td ></td>
							<td></td>
						</tr>
					</table>
					<hr color="#191995">
					</p>
					<p height="60"><input type="submit" name="btnSubmit" value="Submit">
								<input type="hidden" name="ID" value='<%=Request.Form("ID")%>'>
								<input type="reset" value="Reset"></p>
					<p>
					</form>
					</td>
			</tr>
		</table>
	</body>

</html>

