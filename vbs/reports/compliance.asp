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
			


<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="" || value!="sounders" )
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtPassword,"The Password is wrong")==false) {txtPassword.focus(); return false;};
		}
		}

	</SCRIPT>

					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRSNurse
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					%>
			<tr>
			
			
				
				<td valign="top" width="597">
					
					<hr>



		<table border=0 cellpadding="0" cellspacing="0" width="100%">
			<tr><form onsubmit="return formvalidation(this)"  action="ComplianceProtected.asp" method=post name=frmDisplay>
			    <td align="center">Password:<input type=password name="txtPassword" size=15 maxlength=15></td>
			<%'Verify user access rights
				Dim UserRS
				Dim FullAccess
				Set UserRS=Server.CreateObject("ADODB.recordset")
				Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

				FullAccess= UserRS("FullAccess")
				UserRS.Close
				Set UserRS=Nothing

				If FullAccess then%>

			   <td><input type=submit name=btnSubmit value="View">
			<%End If%>
					</form></td>
			</tr>
					</table>
		<%
					
					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

