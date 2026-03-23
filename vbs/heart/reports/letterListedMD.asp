<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objCmd
					Dim oConn
					Dim objCmd1
					Dim strValues
					Dim note
					Dim objParm1
					Dim datedisplay
					Dim MRN
					Dim sql
					Dim strSQL
					Dim conn_mind
					Dim strSQL1
					Dim objRS1
					dim UserRS
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput

					dim objREmploy

					Dim patno
                    Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")


                    adCmdText = 1

						 Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qHeartWaitlistID"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDList"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("WaitID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

                    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				    objRS1.Open "Select * from qPhysicians where PatientID ="&objRS("PatientID")&"  order by Referring desc, PhysicianID desc ", Oconn, 1, 3


						note = "<html>"
						note = note &"<table>"
						note = note &"<tr><td width='65%'></td>"
						note = note &"<td width='35%' align=right><img src='UWMedicine.gif'></td></tr>"
						note = note &"<tr><td>"&FormatDateTime(Date,1)&"</td>"
						note = note &"<td align=right><i><b style='mso-bidi-font-weight:normal'><istyle='mso-bidi-font-style:normal'><span style='font-size:16.0pt;font-family:Franklin Gothic Medium;mso-fareast-font-family:Times New Roman;mso-bidi-font-family:'Times New Roman';mso-ansi-language:EN-US;mso-fareast-language:EN-US;mso-bidi-language:AR-SA'>Department of Surgery</span></i></b></td></tr>"
						note = note &"<tr>"
						note = note &"<tr></tr>"
						note = note &"<td></td>"
						note = note &"<td><b style='mso-bidi-font-weight:normal'><span style='font-size:12.0pt;font-family:Lucida Sans Unicode'>Heart Transplant Program<o:p></o:p></span></b></td></tr>"
						if Len(objRS1("Prefixe"))>0 then
						note = note &"<tr><td>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")&"</td>"
						else
						note = note &"<tr><td>"&objRS1("FName")&" "&objRS1("LName")&", MD</td>"
						End If
						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>University of Washington Medical Center</span></td></tr>"
						if Len(objRS1("Address1"))>0 then
							note = note &"<tr><td>"&objRS1("Address1")&"<br>"&objRS1("Address2")&"</td>"
						Else
							note = note &"<tr><td>"&objRS1("Address2")&"</td>"
						End If

						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>Box 356171<br>Seattle, WA 98195-6175</span></td></tr>"
						note = note &"<tr><td>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")&"<br><br>"
						if Len(objRS1("Fax"))>0 then
						note = note &"Fax: "&objRS1("Fax")
						End If
						note = note &"</td>"
						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td></tr>"
						note = note &"</table>"

						note = note &"<p>"


						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear Dr."&objRS1("LName")&","

					    note = note &"<br>"


						note = note &"<br>On behalf of the University of Washington Medical Center (UWMC) Heart Transplant Program, it is a pleasure to notify you that "
						If objRS("Gender")="M" then
						note = note &"Mr. "
						 else
						note = note &"Ms. "
						End If
						note = note &objRS("FirstName")&" "& objRS("LastName")&" was placed on the national waiting list for a heart transplant at UWMC on "&FormatDateTime(objRS("StartDate"),1)&"."
						note = note &"<br>"
						note = note &"<br>Enclosed please find a summary of "
						If objRS("Gender")="M" then
						note = note &"Mr. "
						 else
						note = note &"Ms. "
						End If
						note = note &objRS("LastName")&"'s Pre-Transplant evaluation for your records."
						note = note &"<br>"
						If objRS("Gender")="M" then
						note = note &"<br>While he awaits transplant we will follow him concurrently with you.  We will see him in the UWMC Pulmonary Clinic approximately every two to three months."
						 else
						note = note &"<br>While she awaits transplant we will follow her concurrently with you.  We will see her in the UWMC Pulmonary Clinic approximately every two to three months."
						End If
						If objRS("Gender")="M" then
						note = note &" We look forward to working with you throughout all phases of his care as a transplant patient."
						Else
						note = note &" We look forward to working with you throughout all phases of her care as a transplant patient."
						end If
						note = note &"<br>"
                        note = note &"<br>Please do not hesitate to contact us if we can provide any additional information or if you have any questions."
                        note = note &"<br>"
                        note = note &"<br>"
				        note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
					    note = note &"<br>"
						note = note &"<br>"
						note = note &"<br><i>UWMC Heart Transplant Team</i>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Enclosure"
						note = note &"<br>"
						note = note &"<br>Cc:"
						objRS1.MoveNext
						Do While Not objRS1.EOF
						note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if Len(objRS1("Address1"))>0 then
							note = note &"<br>"&objRS1("Address1")
							End If
							if Len(objRS1("Address2"))>0 then
							note = note &"<br>"&objRS1("Address2")
							End If
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
							note = note &"<br>"
						objRS1.MoveNext
							Loop
						note = note & "</html>"

If Request.Form("btnSubmit") = "SEND" Then

	 response.write request.Form("txtNote")

		patno = "U" & Replace(objRS("HospitalNum"),"-","")
		saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,"","","","","",""


else 	%>

    <form action="letterListedMD.asp?Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form2">

		<%

		'	<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		'   <input type=submit name=btnSubmit value="SEND" >

		%>
		<input type=hidden name="txtNote" value="<%=note%>" ></form>
<br><br>
		<%response.write note%>

	<%End If


				'Close and dereference database objects

                    'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					objRS1.Close
					Set objRS1 = Nothing

					UserRS.Close
	                Set UserRS = Nothing


					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
