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
					Dim objREmploy
					Dim patno,organ,organc
					If Request("Organ") = "Lung" Then
					  organ = "lung"
					  organc = "Lung"
					Else
					  organ = "heart/lung"
					  organc = "Heart/Lung"
					End If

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
					objCmd.CommandText = "qLungWaitlistID"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "IDList"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("WaitID")

					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute


						note = "<html>"
						note = note &"<table>"
						note = note &"<tr><td width='65%'></td>"
						note = note &"<td width='35%' style='font:28pt Goudy Old Style'>UW Medicine</td></tr>"
						note = note &"<tr><td>"&FormatDateTime(Date,1)&"</td>"
						note = note &"<td><b style='mso-bidi-font-weight:normal'><span style='font-size:12.0pt;font-family:Lucida Sans Unicode'>Department of Surgery<o:p></o:p></span></b></td></tr>"
						note = note &"<tr><td></td>"
						note = note &"<td><b style='mso-bidi-font-weight:normal'><span style='font-size:12.0pt;font-family:Lucida Sans Unicode'>Lung Transplant Program<o:p></o:p></span></b></td></tr>"
						note = note &"<tr><td>"&objRS("FirstName")&" "& objRS("LastName")
						If Len(Trim(objRS("GuarSal"))) > 0 Then note = note &"<br>"&objRS("GuarSal")
						note = note &"</td><td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>University of Washington Medical Center</span></td></tr>"
						note = note &"<tr><td>"&newstr(objRS("Address"))&"</td>"
						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>Box 356175<br>Seattle, WA 98195-6175</span></td></tr>"
						note = note &"<tr><td>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&"<br><br></td>"
						note = note &"<td><span style='font-size:9.0pt;font-family:Lucida Sans Unicode'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td></tr>"
						note = note &"</table>"
						note = note &"<p>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear "
						If objRS("Gender")="M" then
							note = note & "Mr. "&objRS("LastName")&","
						Else
							note = note & "Ms. "&objRS("LastName")&","
						End If
						If Len(Trim(objRS("GuarSal"))) > 0 Then note = note & " "&objRS("GuarSal")&","
					    note = note &"<br>"
						note = note &"<br>On behalf of the UW Medicine Lung Transplant Program, we are very pleased to inform you that you have been accepted for " & organ & " transplant at the University of Washington Medical Center.  On "&FormatDateTime(objRS("StartDate"),1)&" your name was placed on the active UNOS waiting list.  There are several important things to keep track of during your time on the waiting list."
						note = note &"<br>"
						note = note &"<br>It is very important that you continue to see your local pulmonologist and other physicians in addition to having regular appointments with your UW Medicine pulmonologist.  We recommend that you see your UW Medicine pulmonologist, "&objRS("FullName")&", MD, approximately every 3 months while on the waiting list and more often if your condition changes.  It is essential that you keep us informed of any changes in your health.  We recommend that you get your annual flu vaccine every fall before and after transplant."
						note = note &"<br>"
						note = note &"<br>Please be sure to carry your cellular phone <u>at all times</u>.  When an organ becomes available, the transplant coordinator will call you at home first and if you are not home, they will try to reach you on your cell phone.  If you receive a message from the Transplant Coordinator, please call the UW Medicine Paging Operator at <b>(206) 598-6190</b> and ask for the <b>Heart - Lung DONOR Transplant Coordinator</b> on call.  The Paging Operator will take the phone number where you can be reached and will then contact the Coordinator.  The Coordinator will call you back at the number you gave to the Paging Operator.  Please be patient and keep your telephone line open!  It may take up to 15 minutes for the Coordinator to call you since they are often making multiple calls to coordinate the recovery of donor organs."
						note = note &"<br>"
                        note = note &"<br>Please notify the UW Medicine Lung Transplant Program if any of the following occur:"
                        note = note &"<br>"
                        note = note &"<ul style='margin-top:0in' type=disc><li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>Changes to</span></li>"
                            note = note &"<ul style='margin-top:0in' type=disc><li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>Insurance</span></li>"
                            note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>Mailing address</span></li>"
                            note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>Home address</span></li>"
                            note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>Your medications</span></li>"
                            note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>Your home and / or cellular phone numbers</span></li>"
                            note = note &"</ul>"
                        note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>You become ill</span></li>"
                        note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>You require hospitalization</span></li>"
                        note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>Your receive a blood transfusion</span></li>"
                        note = note &"<li class=MsoNormal ;mso-list:l0 level1 lfo1; tab-stops:list .5in'><span style='font-size:9pt'>You are a greater travel distance from UW Medicine than your home address</span></li>"
                        note = note &"</ul>"

				        note = note &"<p>Although you may be listed for transplantation at the University of Washington Medical Center you also have the option to be listed at other centers.  Listing at programs in other regions of the country may change your waiting time.  You may check the UNOS website at <u>www.unos.org</u> to determine the waiting times for different regions of the country.  Listing at programs in other geographic areas may require that you be physically able to travel to these programs for evaluation."
						note = note &"<br>"
				        note = note &"<br>In compliance with UNOS Bylaws, the University of Washington Medical Center Lung Care Line has established an on-call plan which provides coverage for the " & organ & " transplant program, including transplant surgeon and transplant physician support and availability 365 days a year, 24 hours a day, and 7 days a week.  This 24 hour / 7 day a week schedule provides for a transplant surgeon and a transplant physician to be on the premises within one hour (ground transportation time) to address urgent patient issues and to facilitate organ acceptance, procurement and implantation."
				        note = note &"<br>"
				        note = note &"<br>Attached is the Patient Information Letter from the United Network for Organ Sharing (UNOS).  It describes the services and information offered to patients by UNOS and the Organ Procurement and Transplantation Network."
				        note = note &"<br>"
				        note = note &"<br>Being on the waiting list may be a challenging time emotionally and we encourage you to live as normally as possible during this time.  Some patients find participation in the UW Medicine Lung Transplant Support Group helpful. There is also a special support group for caregivers. If you have access to the internet, you may find helpful information on the UNOS website at <u>www.unos.org</u>, and on the Second Wind website at www.ustransplant.org."
				        note = note &"<br>"
				        note = note &"<br>Please feel free to contact any of the UW Medicine Pre Lung Transplant Team members at <b>(206) 598-5277</b> if we can assist you in any way or if you have questions.  Our email address is <u>uwlungtx@u.washington.edu</u> and our fax number is (206) 598-3425."
                        note = note &"<br>"
				        note = note &"<br>"
						note = note &"<br>Sincerely,"
						note = note &"<br>"
					    note = note &"<br>"
						note = note &"<br>"
						note = note &"<br><i>UW Medicine Lung Transplant Team</i>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Enclosure"
						note = note & "</html>"

If Request.Form("btnSubmit") = "SEND" Then
	response.write request.Form("txtNote")
	patno = "U" & Replace(objRS("HospitalNum"),"-","")
	saveNote Mid(patno,1,8),request.form("txtNote"),"TRANO^flex","Transplant Services",Date,"","","","","",""
Else%>
    <form action="letterListedPatient.asp?WaitID=<%=Request.QueryString("WaitID")%>&Organ=Lung" method=post name=frmDisplay ID="Form2">
	<font color="red"><b>Send to Orca</b></font>
	<input type=submit name=btnSubmit value="SEND" >
	<input type=hidden name="txtNote" value="<%=note%>" ></form>
	<br><br>
	<%Response.write note
End If
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					UserRS.Close
	                Set UserRS = Nothing


					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
