<html>
	<head>
		<title>MAX</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor=white>
					<table border=0 cellpadding="0" cellspacing="0" width=460>
						<tr>
							<td><form action="patient.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Letters to Patient"></form></td>
							<td><form action="physician.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Letters to Physicians"></form></td>
							<td><form action="other.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Letters to Other"></form></td>
							</tr>
						<tr>
							<td><form action="UNOS.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="UNOS Reports"></form></td>
							<td><form action="clinicalCare.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
									<input style="width:140px" type=submit name=btnSubmit value="Clinical Care Notes"></form></td>
						</tr>
					</table>
	</body>
</html>