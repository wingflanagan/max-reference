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
					Dim objCmd3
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
					Dim objRS3
					Dim MindRS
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
					Dim objREmploy
				    Dim patno,rs,rsm,labDt,labPanel
                    Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                   
                    adCmdText = 1

                    Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS1 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "LetterPatientCommittee"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "IDConference"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = Request.QueryString("Conf")

							objCmd1.Parameters.Append objParm1

							Set objRS1 = objCmd1.Execute
					%>

						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
				<%
						note = "<html>"
					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.ListReferringMD Where ReferralID="&Request.QueryString("Referral")&" ", oConn,1 , 3

						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS("FName")&" "& objRS("LName")
						if Len(objRS("Prefixe"))>0 then 
						note = note &", "&objRS("Prefixe")
						else 
						note = note &", MD"
						End If
						if len(objRS("Address1"))>0 then 
						note = note &"<br>"&objRS("Address1")
						End If
						if len(objRS("Address2"))>0 then 
						note = note &"<br>"&objRS("Address2")
						End If
						note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")
						note = note &"<br>"
						note = note &"<br>"
						
						
						note = note &"<br>RE: "&objRS1("Firstname")&" "&objRS1("Lastname")&", DOB: "&objRS1("DOB")
						
						note = note &"<br><br><br>Dear "&objRS("FName")&" "& objRS("LName")
						if Len(objRS("Prefixe"))>0 then 
						note = note &", "&objRS("Prefixe")
						 else
						note = note &", MD"
						End If
						note = note &"<br>"
					
						
						note = note &"<br>Thank you for your consideration to refer this patient to the University of Washington Medical Center for "&objRS1("Organ")&" transplant."
						note = note &"<br>Our team has reviewed the records and we have determined we cannot accept this referral at this time."
						note = note &"<br><br>The reasons are:"
						
						
						note = note &"<br><textarea rows=5 cols=80 style='border: none'>"&objRS1("OtherContraindications")&"</textarea>"
						
						
						note = note &"<br><br>Please note we will welcome a re-referral when clinical condition improves."
						note = note &"<br><br>Do not hesitate to contact the Transplant Nurse Coordinator, "&objRS1("EmployFName")&" "&objRS1("EmployLname")&", RN at "&objRS1("Phone")&" with any questions or concerns."

						note = note &"<br><br><br><br>Sincerely,"
						note = note &"<br>"

						note = note &"<br>"
						note = note &"<br>Transplant Team"
						note = note &"<br>University of Washington Kidney/Pancreas Transplant Program"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Cc: UMWC Medical Records (U"&objRS1("HospitalNum")&"); DOB: "&objRS1("DOB")

					 
					   
						note = note & "</html>"

	response.write note
					    

                    'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing
							Set objParm1 = Nothing
							Set objCmd1 = Nothing
					objRS.Close
					Set objRS = Nothing
					
									%>
					</p>

	</body>

</html>
