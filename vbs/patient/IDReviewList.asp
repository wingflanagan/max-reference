<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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

					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objRS1bis
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim objRS7
					Dim jDate
					Dim iblank
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim strSQL7
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim patno
					Dim CalculINR
					Dim tatyana
					Dim conn_mind
					Dim ISReviewer
					Dim note
					dim npi1
					npi1 = 0
					dim npi2
					npi2 = 0
					Dim datedisplay
					dim npi3
					Dim objRSNC
					npi3 = 0
					dim npi4
					npi4 = 0
					Dim MindRS
					Dim MindRS1
					Dim adVarChar
					Dim UserRSLung
					Dim UserRSHeart
					Dim adDate
					Dim istep
					Dim jstep
					Dim objRSU
					Dim AuthReviewID
					AuthReviewID=""
					Dim MindRSTest
					DIm objRSTest
					Dim UserRS1
					Dim UserRS
					Dim UserNC
					Dim myMail
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrAnd(str)
					newstrAnd = Replace(replace(Replace(str, "&quot;" , "''"), "&", " and "), "#", "Number ")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					 Server.ScriptTimeout = 180

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					adCmdText = 1

					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
                    ISReviewer=0
                    If not UserRS1.EOF then
                     if UserRS1("Job")="ID Reviewer" then
                     ISReviewer=1
                     end If
                    End If

%>

				<td valign="top" width="597">
<%
If Request.Form("Action") = "Save" Then
	If Request.Form("btnSubmit") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * from max_adm.qIDReviewAllOrgan  ", oConn, 1, 3

					Do While not objRS1.EOF


						'Start building the SQL string to update IDReview table
						strSQL = "UPDATE IDReview SET "
						strSQL = strSQL & " PatientID = '"&Cstr(objRS1("PatientID"))&"'"
						'Add the value to the SQL string
						If Request.Form("txtRemoved"&objRS1("ReviewID"))=1 then
						strSQL = strSQL & ", Removed = '1'"
						strSQL = strSQL & ", RemovalUser = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
						End IF

						If Len(Request.Form("txtComments"&objRS1("ReviewID")))>0 then
						strSQL = strSQL & ", Comments = '"& Cstr(newstr(Request.Form("txtComments"&objRS1("ReviewID"))))&"'"
						strSQL = strSQL & ", MDReview = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", ReviewDate = '"&Now()&"'"
						End If

						If Len(Request.Form("txtComments2"&objRS1("ReviewID")))>0 then
						strSQL = strSQL & ", Comments2 = '"& Cstr(newstr(Request.Form("txtComments2"&objRS1("ReviewID"))))&"'"
						strSQL = strSQL & ", MDReview2 = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", Review2Date = '"&Now()&"'"
						End If

						If Len(Request.Form("txtComments3"&objRS1("ReviewID")))>0 then
						strSQL = strSQL & ", Comments3 = '"& Cstr(newstr(Request.Form("txtComments3"&objRS1("ReviewID"))))&"'"
						strSQL = strSQL & ", MDReview3 = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", Review3Date = '"&Now()&"'"
						End If


						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" & objRS1("ReviewID")&") "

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



					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

	End If

	Set objRS1 =  Server.CreateObject("ADODB.Recordset")
	objRS1.Open "Select * from max_adm.qIDReviewAllOrgan  ", oConn, 1, 3

					Do While not objRS1.EOF

	                If Request.Form("btnSubmit"&objRS1("ReviewID")) = "Email Now 1st" then

	                'update IDReview table with info
	                    'Start building the SQL string to update IDReview table
						strSQL = "UPDATE IDReview SET "
						'Add the value to the SQL string
						strSQL = strSQL & " NCNotifiedBy = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", DateNCNotified = '"&Now()&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" & objRS1("ReviewID")&") "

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

                    if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then
                        Set UserRSLung=Server.CreateObject("ADODB.recordset")
					    Set UserRSLung = oConn.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                             'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into LungCommunication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRSLung("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

                        'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qLungNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                        UserRSLung.Close
					    Set UserRSLung = Nothing

                    ElseIf objRS1("Organ") = "Heart" then


                         Set UserRSHeart=Server.CreateObject("ADODB.recordset")
					    Set UserRSHeart = oConn.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                             'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into HeartCommunication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRSHeart("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

                             'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qHeartNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                        UserRSHeart.Close
					    Set UserRSHeart = Nothing

                  Else
					'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRS1("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing



					'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                End If
 					End if

 				If Request.Form("btnSubmit"&objRS1("ReviewID")) = "Email Now 2nd" then

	                'update IDReview table with info
	                    'Start building the SQL string to update IDReview table
						strSQL = "UPDATE IDReview SET "
						'Add the value to the SQL string
						strSQL = strSQL & " NCNotifiedBy2 = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", DateNCNotified2 = '"&Now()&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" & objRS1("ReviewID")&") "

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

                    if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then
                        Set UserRSLung=Server.CreateObject("ADODB.recordset")
					    Set UserRSLung = oConn.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                             'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into LungCommunication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRSLung("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments2")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

                        'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments2"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qLungNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                        UserRSLung.Close
					    Set UserRSLung = Nothing

                    ElseIf objRS1("Organ") = "Heart" then


                         Set UserRSHeart=Server.CreateObject("ADODB.recordset")
					    Set UserRSHeart = oConn.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                             'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into HeartCommunication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRSHeart("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments2")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

                             'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments2"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qHeartNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                        UserRSHeart.Close
					    Set UserRSHeart = Nothing

                  Else
					'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRS1("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments2")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing



					'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments2"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                End If
 					End if

 				If Request.Form("btnSubmit"&objRS1("ReviewID")) = "Email Now 3rd" then

	                'update IDReview table with info
	                    'Start building the SQL string to update IDReview table
						strSQL = "UPDATE IDReview SET "
						'Add the value to the SQL string
						strSQL = strSQL & " NCNotifiedBy3 = '"& Cstr(UserRS("UserName"))&"'"
						strSQL = strSQL & ", DateNCNotified3 = '"&Now()&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (ReviewID =" & objRS1("ReviewID")&") "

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

                    if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then
                        Set UserRSLung=Server.CreateObject("ADODB.recordset")
					    Set UserRSLung = oConn.Execute("SELECT * FROM LungEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                             'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into LungCommunication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRSLung("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments3")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

                        'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments3"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qLungNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                        UserRSLung.Close
					    Set UserRSLung = Nothing

                    ElseIf objRS1("Organ") = "Heart" then


                         Set UserRSHeart=Server.CreateObject("ADODB.recordset")
					    Set UserRSHeart = oConn.Execute("SELECT * FROM HeartEmployees WHERE EmployeeLogin = '" &Session("user_id")& "'")

                             'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into HeartCommunication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRSHeart("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments3")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing

                             'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments3"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qHeartNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                        UserRSHeart.Close
					    Set UserRSHeart = Nothing

                  Else
					'Add a Communication Note
						'Start building the SQL string
					strInsert = "Insert into Communication (PatientID "
					strValues = "Values (" &objRS1("PatientID") &" "

					'Add the value if present
					strInsert = strInsert & ", ComDate"
					strValues = strValues &", '"&Date()&"' "

					strInsert = strInsert & ", EmployeeID"
					strValues = strValues &", '"& Cstr(UserRS1("EmployeeID"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", 'Medical info' "


					strInsert = strInsert & ", Message"
					strValues = strValues &", 'From ID Review: "&objRS1("Comments3")&"' "


					'Create the command object
					Set objCmd2 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = strInsert &") "& strValues &")"
					objCmd2.CommandType = adCmdText

					'Execute the command
					objCmd2.Execute

					'Close and dereference database objects
					Set objCmd2 = Nothing



					'Email NC and CC user

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From=userRS1("Email")
							myMail.Cc=userRS1("Email")

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update
							myMail.TextBody="ID Review on "&Date()&" for patient "&newstr(objRS1("Firstname"))&" "&objRS1("Lastname")&" U"&Replace(Replace(objRS1("HospitalNum"), "#", "''"), CHR(34), "&pound;")&": "&newstrAnd(objRS1("Comments3"))


							Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				            objRSNC.Open "Select Email from qNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3

							If Len(objRSNC("Email"))>0 then
							myMail.To=objRSNC("Email")
							Else
							myMail.To=""
							End If

							objRSNC.Close
		                    Set objRSNC = Nothing

							myMail.Send
							set myMail=nothing

                End If
 					End if

	                objRS1.MoveNext
	                Loop

        objRS1.Close
		Set objRS1 = Nothing

End If

			'Display all patients to review

					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>Daily Infectious Disease Review</b></font></td>
					</tr>
			</table>
			<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "SELECT datediff(mi,LastKPLDate,getdate()) FROM IDReviewDate",oConn,1,3%>
			<p><font color="#191995" size=3><b>All Solid Organs Post-Transplant</b></font><br>Labs as of <%=objRS1(0)%> min ago (updates trihourly)</p>
			<%objRS1.Close
			Set objRS1 = Nothing

            if Request.QueryString("ORD")="PA" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrgan order by LastName ASC, CultureDate Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="OR" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrgan order by Organ, LastName ASC, CultureDate Asc" , oConn, 1, 3
            Elseif Request.QueryString("ORD")="DA" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrgan order by CultureDate DESC, LastName ASC" , oConn, 1, 3
             Elseif Request.QueryString("ORD")="SI" then
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrgan order by Site, LastName ASC,CultureDate Asc" , oConn, 1, 3

            Else
			Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrgan order by LastName ASC, CultureDate Asc" , oConn, 1, 3
            End If
response.write Request.QueryString("id")
			%>

			<form action="IDReviewList.asp" method="post" name="frmUpdate">
			<input type=submit name=btnSubmit value="Save">

			<br /><br />
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
			 <%if ISReviewer=1 then %>
				<th bgcolor="#dbdbdb"><font size="-1">Remove</font></th>
			 <%end if %>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewList.asp_ORD=PA><font size="-1">Patient Name</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewList.asp_ORD=OR ><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Nurse Coord</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Collect Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewList.asp_ORD=DA ><font size="-1">Update Date</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/patient/IDReviewList.asp_ORD=SI><font size="-1">Site/Test</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Unit in House</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Reviewed By</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Review Comments</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Inform NC</font></th>

			<%If not objRS1.EOF  then
				objRS1.MoveFirst
				Do While not objRS1.EOF

				patno = "U" & Replace(objRS1("HospitalNum"),"-","")

				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				Set objRSNC =  Server.CreateObject("ADODB.Recordset")
				if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then
				objRS4.Open "Select TxDate from LungTransplants Where ReferralID =" &objRS1("ReferralID")&" ", oConn,1 , 3
				objRSNC.Open "Select EmployFName,EmployLName  from qLungNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3
				Elseif objRS1("Organ")="Heart" then
				objRS4.Open "Select TxDate from HeartTransplants Where ReferralID =" &objRS1("ReferralID")&" ", oConn,1 , 3
				objRSNC.Open "Select EmployFName,EmployLName from qHeartNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3
				Else
				objRS4.Open "Select TxDate from Transplants Where ReferralID =" &objRS1("ReferralID")&" ", oConn,1 , 3
				objRSNC.Open "Select EmployFName,EmployLName from qNurseEmail where ReferralID ="&objRS1("ReferralID")&"  ", Oconn, 1, 3
				End if


				Set objRS7 = Server.CreateObject("ADODB.Recordset")
				strSQL7 = "Select TxDate from dbo.PatientDemographic INNER JOIN dbo.PreviousTX ON dbo.PatientDemographic.PatientID = dbo.PreviousTX.PatientID WHERE  PatientType = 'Outside Tx'  AND dbo.PreviousTX.PatientID =" &objRS1("PatientID")&"   "
				objRS7.Open strSQL7, oConn,1 , 3%>

				<tr>
				     <%if ISReviewer=1 then %>
					<td align="center"><input type=checkbox name="txtRemoved<%=objRS1("ReviewID")%>" value=1 ></td>
					<%end if %>
					<td align="center" width="14%">
                    <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<a  href=<%=Session("max2Url")%>lung/default.aspx?tab=demog&page=vbs/lung/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%elseif objRS1("Organ")="Heart" then %>
					<a href=<%=Session("max2Url")%>Heart/default.aspx?tab=demog&page=vbs/Heart/patient/demographic.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%else %>
					<a  href=<%=Session("max2Url")%>default.aspx?tab=demog&page=vbs/patient/Summary.asp&ID=<%=objRS1("PatientID")%>&MRN=U<%=objRS1("HospitalNum")%> target="MAXSummary"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></a></td>
					<%end if %>
					<td align="center" width="14%"><font size="-2"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%if not objRS4.EOF then response.write objRS4("TxDate")%><%If objRS1("PatientType")="Outside Tx" and not objRS7.EOF then Response.write objRS7("TxDate")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRSNC("EmployFName")&" "&objRSNC("EmployLName")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS1("CollectDate")%></font>&nbsp;</td>
					<td align="center">
					<font size="-2"><a href="https://mindscape.mcis.washington.edu/mindscape-uwmc/mindscape.cgi?_lab+<%=patno%>+0+1+0" target="Mindscape"><%=objRS1("CultureDate")%></a></font></td>

					<td align="center"><font size="-2"><%=objRS1("Site")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=Left(objRS1("Result"),100)%></font>&nbsp;</td>
                    <td align="center"><font size="-2">
                    <%Set objRS3 = conn_mind.Execute("SELECT Unit=isnull(t.unit_cd,'') FROM patient p, sv_ip s, transfer t left join service sv on sv.hosp_id = 'U' and t.svc_cd = sv.svc_cd WHERE  p.pat_no = '"&patno&"' AND p.pat_no = s.pat_no AND s.pat_no = t.pat_no AND s.sv_seq = t.sv_seq AND isnull(s.disch_dt,'') = '' AND isnull(t.eff_thru_dttm,'') = '' AND t.last_trans = 'y'")
                    If Not objRS3.EOF Then Response.Write objRS3("Unit")
                    objRS3.Close
			        Set objRS3 = Nothing%>
                    </font>&nbsp;</td>
					<td align="center">
					    <table>
					    <tr><td><font size="-2"><%if len(objRS1("MDReview"))>0 then response.write objRS1("MDReview")&" "&objRS1("ReviewDate") else response.write "<br><br><br>"%></font></td></tr>
					    <tr><td><font size="-2"><%if len(objRS1("MDReview2"))>0 then response.write objRS1("MDReview2")&" "&objRS1("Review2Date") else response.write "<br><br><br>"%></font></td></tr>
					    <tr><td><font size="-2"><%if len(objRS1("MDReview3"))>0 then response.write objRS1("MDReview3")&" "&objRS1("Review3Date") else response.write "<br><br><br>"%></font></td></tr>
					    </table>
					 </td>


					<td align="center">
					    <table>
					    <%if Len(objRS1("MDReview"))>0 then%>
					    <tr><td> <font size="-2"><textarea readonly rows=2 cols=30 ><%=objRS1("Comments")%></textarea></font></td></tr>
					    <%else %>
					    <tr><td><font size="-2"><textarea rows=2 cols=30 name="txtComments<%=objRS1("ReviewID")%>" ><%=objRS1("Comments")%></textarea></font></td></tr>
                        <%end if %>

					    <%if Len(objRS1("MDReview2"))>0 then%>
					    <tr><td> <font size="-2"><textarea readonly rows=2 cols=30 ><%=objRS1("Comments2")%></textarea></font></td></tr>
					    <%else %>
					    <tr><td><font size="-2"><textarea rows=2 cols=30 name="txtComments2<%=objRS1("ReviewID")%>" ><%=objRS1("Comments2")%></textarea></font></td></tr>
                        <%end if %>

                        <%if Len(objRS1("MDReview3"))>0 then%>
					    <tr><td> <font size="-2"><textarea readonly rows=2 cols=30 ><%=objRS1("Comments3")%></textarea></font></td></tr>
					    <%else %>
					    <tr><td><font size="-2"><textarea rows=2 cols=30 name="txtComments3<%=objRS1("ReviewID")%>" ><%=objRS1("Comments3")%></textarea></font></td></tr>
                        <%end if %>
                        </table>
					</td>

                      <td>
                         <table>
                         <tr><td>
                             <%If Len(objRS1("DateNCNotified"))>0  then%>
							<font color="red">Nurse informed and you CCed!</font>
							<%Elseif Len(objRS1("Comments"))>0 then%>
							<%if ISReviewer=1 then %>
							<br /><input type=submit name="btnSubmit<%=objRS1("ReviewID")%>" value="Email Now 1st"><br />
							<%end if %>
							<%Else %>
							<br /><br /><br />
							<%End if%>

				        </td></tr>
				        <tr><td>
                             <%If Len(objRS1("DateNCNotified2"))>0  then%>
							<font color="red">Nurse informed and you CCed!</font>
							<%Elseif Len(objRS1("Comments2"))>0 then%>
							<%if ISReviewer=1 then %>
							<br /><input type=submit name="btnSubmit<%=objRS1("ReviewID")%>" value="Email Now 2nd"><br />
							<%end if %>
							<%Else %>
							<br /><br /><br />
							<%End if%>

				        </td></tr>
				        <tr><td>
                             <%If Len(objRS1("DateNCNotified3"))>0  then%>
							<font color="red">Nurse informed and you CCed!</font>
							<%Elseif Len(objRS1("Comments3"))>0 then%>
							<%if ISReviewer=1 then %>
							<br /><input type=submit name="btnSubmit<%=objRS1("ReviewID")%>" value="Email Now 3rd"><br />
							<%end if %>
							<%Else %>
							<br /><br /><br />
							<%End if%>

				        </td></tr>
                         </table>
                    </td>

					</tr>
			        <%objRS7.Close
					Set objRS7 = Nothing
					objRS4.Close
					Set objRS4 = Nothing
					objRSNC.Close
		            Set objRSNC = Nothing
				objRS1.MoveNext
				Loop%>


			<%End IF

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>


					<input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">

					</form>


			<%

					If Len(Request.QueryString("ID"))>0 then
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
					End If

					UserRS.Close
					Set UserRS = Nothing

					UserRS1.Close
					Set UserRS1 = Nothing

					oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>


