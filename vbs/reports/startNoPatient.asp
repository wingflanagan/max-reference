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
					
					
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Reports</b></font></td>
					</tr>
					</table>	
					<h2>These reports are not Patient specific
					<br>Select first a Patient in Find to access reports specific to Patient</h2>
					
					<p>Click on button to select a type of reports</p>
			<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr></tr>
						<tr><td></td>
							<td  ><form action="list.asp" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="Lists of Patients"></form></td>													
						<td><form action="QA.asp" method=post name=frmDisplay>
									<input type=submit name=btnSubmit value="QA Reports"></form></td>
						</tr>
					</table>	
					</td>
			</tr>
		</table>
	</body>

</html>

