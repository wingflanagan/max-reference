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
				
				<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Search for Care Center</b></font></td>
					</tr>
				</table>
					<h2>Enter information on Center</h2>
					<Form Method="post" Action="findCenterResponse.asp"  name=frmDisplay>
					
					<p> Choice Type of Center: <Select name=txtCenterType >
											<option>
											<Option>Dialysis Center
											<Option>Hospice
											<Option>Hospital
											<Option>Imaging Center
											<Option>Laboratory
											<Option>Pharmacy
											<option>Skilled Care
											</Select>
					<br /><br />And/Or Center Name: <Input Type="text" size=30 maxlength=255 Name="txtCenterName">
					 City: <Input Type="text" size=20 maxlength=255 Name="txtCity"></p>	
					<p><Input  Type="submit" Value="Submit">
					<Input Type="reset" Value="Reset"></p>
					</Form> 
					
						
							
							
					</td>
			</tr>
		</table>
	</body>

</html>

