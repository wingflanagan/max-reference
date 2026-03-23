<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
					dim objREmploy,lungType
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
					objCmd.CommandText = "qLungTxClinical"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDTransplant"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Tx")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

				    Set objRS1 = oConn.Execute("SELECT 'U'+Replace(HospitalNum,'-','') FROM PatientDemographic WHERE PatientID = "&objRS("PatientID"))
				    MRN = objRS1(0)
					objRS1.Close
					Set objRS1 = Nothing

					If Request.Form("Action") = "Send" Then
					    saveNote MRN,Request("note"),"TRANO^flex","Transplant Services",Date,"","","","","",""
					    Response.Write "<p><font size=+1 color=purple>Sent to ORCA</font></p>"
					    Response.Write Request("note")
					    Response.End
					End If

				    Set objRS1 = oConn.Execute("SELECT * FROM qPhysicians" & _
				    " WHERE PatientID = "&objRS("PatientID")&_
				    " AND Inactive = 0" & _
				    " AND Referring = 1" & _
				    " ORDER BY PhysicianID desc")
				    If objRS1.EOF Then
				        Response.Write "<br><p align=center><font color=red><b>No Referring Physician found.  Add on Providers screen.</p>"
				        Response.End
				    ElseIf Len(objRS("LungType")) = 0 Then
				        Response.Write "<br><p align=center><font color=red><b>Please assign the Lung Transplanted.</p>"
				        Response.End
				    Else
						note = "<html>"
						note = note &"<table>"
						note = note &"<tr valign=top><td width='60%'>"&FormatDateTime(Date,1)&"</td>"
						note = note &"<td width='40%' style='font:28pt Goudy Old Style'>UW Medicine</td></tr>"
						note = note &"<tr><td></td>"
						note = note &"<td><i><b style='mso-bidi-font-weight:normal'><istyle='mso-bidi-font-style:normal'><span style='font-size:16.0pt;font-family:Franklin Gothic Medium;mso-fareast-font-family:Times New Roman;mso-bidi-font-family:'Times New Roman';mso-ansi-language:EN-US;mso-fareast-language:EN-US;mso-bidi-language:AR-SA'>Department of Surgery</span></i></b></td></tr>"
						note = note &"<tr>"
						note = note &"<tr></tr>"
						note = note &"<td></td>"
						note = note &"<td><b style='mso-bidi-font-weight:normal'><span style='font-size:12.0pt;font-family:Lucida Sans Unicode'>Lung Transplant Program<o:p></o:p></span></b></td></tr>"
						note = note &"<tr><td></td>"
						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>University of Washington Medical Center</span></td></tr>"
						note = note &"<tr><td></td>"
						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>1959 NE Pacific Street, Box 356175<br>Seattle, WA 98195-6175</span></td></tr>"
						note = note &"<tr><td></td>"
						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td></tr>"
						note = note &"</table>"

						note = note &"<p>"
						if Len(objRS1("Prefixe"))>0 then
					    note = note &objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
					    Else
					    note = note &objRS1("FName")&" "&objRS1("LName")&", MD"
					    End If
					    if Len(objRS1("Address1"))>0 then
							note = note &"<br>"&objRS1("Address1")&"<br>"&objRS1("Address2")
						Else
							note = note &"<br>"&objRS1("Address2")
						End If
						note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
						if Len(objRS1("Fax"))>0 then
						note = note &"<br>Fax: "&objRS1("Fax")
						End IF
						note = note &"<br>"
						note = note &"<br>Re: "&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br>DOB: "&objRS("DOB")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear Dr."&objRS1("LName")&","

					    note = note &"<br>"


						note = note &"<br>On behalf of the University of Washington Medical Center (UWMC) Lung Transplant Program, it is a pleasure to notify you that "
						If objRS("Gender")="M" then
						note = note &"Mr. "
						 else
						note = note &"Ms. "
						End If
						If InStr(objRS("RecipientCat"),"Simultaneous") > 0 Then
						  lungType = objRS("RecipientCat")
						Else
						  lungType = Left(objRS("LungType"),Len(objRS("LungType"))-9) & " Lung"
						End If
						note = note &objRS("FirstName")&" "& objRS("LastName")&" underwent a successful "&lungType&" Transplant at UW Medicine on "&FormatDateTime(objRS("TxDate"),1)&"."
						note = note &"<br>"
						note = note &"<br>We look forward to following "
						If objRS("Gender")="M" then
						note = note &"Mr. "
						 else
						note = note &"Ms. "
						End If
						note = note &objRS("LastName")&" throughout "
						If objRS("Gender")="M" then
						note = note &"his "
						 else
						note = note &"her "
						End If
						note = note &"post-transplant phase of care. We will continue to update you regarding "
						If objRS("Gender")="M" then
						note = note &"his "
						 else
						note = note &"her "
						End If
						note = note &"progress."
						note = note &"<br>"

                        note = note &"<br>Please do not hesitate to contact us if we can provide any additional information, or if you have any questions or concerns."
                        note = note &"<br>"
                        note = note &"<br>"
				        note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
					    note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>UW Medicine Lung Transplant Team"
						note = note &"<br>"
						objRS1.Close
						Set objRS1 = Nothing
				    	Set objRS1 = oConn.Execute("SELECT * FROM qPhysicians" & _
				    	" WHERE PatientID = "&objRS("PatientID")&_
				    	" AND Inactive = 0" & _
				    	" AND Referring != 1" & _
				    	" ORDER BY PhysicianID desc")
						If Not objRS1.EOF Then note = note & "<br>Cc:"
						Do While Not objRS1.EOF
							note = note &"<br>"&objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Prefixe")
							if Len(objRS1("Address1"))>0 then
								note = note &"<br>"&objRS1("Address1")
							End If
							if Len(objRS1("Address2"))>0 then
								note = note &"<br>"&objRS1("Address2")
							End If
							note = note &"<br>"&objRS1("City")&", "&objRS1("State")&"  "&objRS1("Zip")
							if Len(objRS1("Fax"))>0 then
								note = note &"<br>Fax: "&objRS1("Fax")
							End If
							note = note &"<br>"
							objRS1.MoveNext
						Loop
						note = note & "</html>"
						Response.Write note%>
						<p style='page-break-before: always'>
						<form action="letterTxedMD.asp?Tx=<%=Request.QueryString("Tx")%>" method=post>
						<input type=hidden name=Action value=Send>
						<input type=hidden name=note value="<%=note%>">
						<input type=submit name=btnSubmit value="Send to ORCA">
						</form>
					<%End If
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					UserRS.Close
					Set UserRS = Nothing
					oConn.Close
					Set oConn = Nothing%>
		</p>
	</body>
</html>