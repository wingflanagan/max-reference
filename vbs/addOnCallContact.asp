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
				
				<td valign="top" width="597"><%
					Dim oConn
					Dim objRS
					Dim objCmd
					Dim objParm
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput	
		%>
					<p>Add a new contact to <%=Request.Form("Action")%> call list<br>
					<form action="oncalllist.asp" method="post" name="frmAdd">
					<input type="hidden" name="Action" value="AddNew">
					<input type="hidden" name="btnSubmit" value="<%=Request.Form("Action")%>" >
					<table border="1" cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Contact Name<font color="Red">*</font></td>
							
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtName size=93  maxlength=150></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Address</td>
							
						</tr>
						<tr>
							<td colspan="3"><input type=text name=txtAddress size=93  maxlength=500></td>
						</tr>
						
						<tr>
							<td bgcolor="#dbdbdb" width="33%">Work Phone</td>
							<td  bgcolor="#dbdbdb" width="33%">Home Phone</td>
							<td  bgcolor="#dbdbdb" width="34%">Pager</td>
						</tr>
						<tr>	
							<td ><input type=text name=txtWPhone size=28 maxlength=50></td>
							<td ><input type=text name=txtHPhone size=28 maxlength=50></td>
							<td ><input type=text name=txtPager size=28 maxlength=50></td>
						</tr>

						<tr>
							<td bgcolor="#dbdbdb">Cell Phone</td>
							<td  bgcolor="#dbdbdb">Fax</td>
							<td  bgcolor="#dbdbdb">Email</td>
						</tr>
						<tr>	
							<td ><input type=text name=txtCellPhone size=28 maxlength=50></td>
							<td ><input type=text name=txtFax size=28 maxlength=50></td>
							<td ><input type=text name=txtEmail size=28 maxlength=50></td>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" colspan="3">Information</td>

						</tr>
						<tr>
							<td colspan="3"><input type=text name="txtInfo" size=93  maxlength=500></td>
						</tr>
				</table>
					<hr color="#191995">
					</p>
					<p height="60"><input type="submit" value="Submit">
							
								<input type="reset" value="Reset"></p>
					<p>
					</form>
					</p>
		
					</td>
			</tr>
		</table>
	</body>

</html>

