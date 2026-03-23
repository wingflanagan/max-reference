<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">





	</head>

	<body >
	
	<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS3
					Dim objCmd3
					Dim strSQL2
					
					Dim objCmd2
					Dim objCmd1
					Dim objRS4
					Dim objRS2
					Dim patno
					Dim note
					Dim myMail
					Dim ProviderSection
					Dim objRS1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					
     Set objRS1 =  Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select* from ImmunoReview where (ReviewID =" & Request.QueryString("ReviewID")&")", oConn, 1, 3


				adCmdText = 1

				'Start building the SQL string to update insurance table
						strSQL = "UPDATE ImmunoReview SET "

						'Add the value to the SQL string
						strSQL = strSQL & " PatientID = '"& Cstr(Request.QueryString("ID"))&"'"
                        strSQL = strSQL & ", RNNote = '"& Cstr(newstr(Request.Form("txtRNNote"&objRS1("ReviewID"))))&"'"
						If (isNull(objRS1("Addendum")) or Len(objRS1("Addendum"))=0) and Len(Request.Form("txtAddendum"&objRS1("ReviewID")))>0 then
							strSQL = strSQL & ", RNNoteAuthenticated = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
							End If


					'Set the Where clause
					strSQL = strSQL & " Where (TxID =" & Request.QueryString("Tx")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	objRS4.Open "Select  TxID, LiverType, KidneyType, PancreasType  from Transplants where TxID=" &Request.QueryString("Tx")&" ", Oconn, 1, 3
	
	%>
	<%If Request.Form("btnSubmit") = "Sent Now" then
	'File name and path we are creating/writing to
							patno = "U" & Replace(objRS("HospitalNum"),"-","")&"_"&Request.Form("ComID")&"_"&request.form("ComDate")
							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
							note = note & "<br>Service Date: "&request.form("ComDate")
							note = note & "<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")&" on "&Date

							note = note & "<p><br>"&newstrAnd(request.form("Message"))
							
							note = note &"<br><br><br><b>Signature Line</b>"
							note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
							note = note &"<br>________________________________________________"
							note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")
							note = note &"<br>Transplant Services<br>Box 356174<br>Seattle, WA"
							
							note = note & "</html>"
			'Response.Write note
			 saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",request.form("ComDate"),"","","","","",""
						   
		End If%>
			
		
	</body>

</html>
