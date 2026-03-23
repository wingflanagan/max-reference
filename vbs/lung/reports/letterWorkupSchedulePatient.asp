<%Option Explicit%>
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
					Dim objRS1
					Dim objCmd3
					Dim objCmd1
					Dim objParm1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					dim mytext
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim newdate
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim PreviousDate
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					dim adVarChar
					dim adDate
					dim objRS2

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterLungPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute%>



						<%If Request.Form("Action") = "Update" Then%>

						<table ID="Table1">
						<tr><td width="65%"></td>
						<td width="35%" align=right><img src="UWMedicine.gif"></td></tr>
						<tr><td></td>
						<td align=right><i><b style='mso-bidi-font-weight:normal'><istyle='mso-bidi-font-style:normal'><span style='font-size:16.0pt;font-family:
"Franklin Gothic Medium";mso-fareast-font-family:"Times New Roman";mso-bidi-font-family:
"Times New Roman";mso-ansi-language:EN-US;mso-fareast-language:EN-US;
mso-bidi-language:AR-SA'>Department of Surgery</span></i></b></td></tr>
						<tr>
						<tr></tr>
						<td></td>
						<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>
						<tr><td><%=FormatDateTime(Date,1)%></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175<br>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td>
						</tr>
						</table>

						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>

						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-lung transplant testing.
						This letter contains important information.
						<br>Please read each section carefully, and call if you have questions.
						You may park in the Patient and Visitors' Parking Lot (Triangle Parking Garage) adjacent to the hospital. Remember to have your parking
						validated before you leave the medical center. If you need directions to the locations of any of your appointments, you can go to the
						Information Desk in the main lobby on the 3rd floor of the medical center.
						<br>
						<br>Please note the important dietary restrictions and special instructions for each day.

						<br>
						<br>
						<br>To cancel or reschedule your appointment, please contact the Pre-Lung Transplant Office at 206-598-5705.
						Transplant related appointments are always made and changed through the transplant office.
						<br>
						<br>Thank you for choosing the University of Washington for your medical care.  We look forward to seeing you.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>UW Medicine Lung Transplant Team
						<br>
						<br>
						<p style="page-break-before: always">
						Patient Name: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>
						U#: <%=objRS("HospitalNum")%>
						<center><b><u><font size=+1>LUNG TRANSPLANT EVALUATION</b></u></font></center>
						<p>
						<%mytext=Replace(Request.Form("txtComments"),vbCrLf,"<BR>")
						mytext=Replace(mytext,vBTab,"<dd>")
						mytext=Replace(mytext,vbformfeed,"<hr><b><u>")
						mytext=Replace(mytext,vbVerticalTab,"</u></b>")
						response.Write mytext%>
						<%=Replace(Request.Form("txtConsultComments"),vbCrLf,"<BR>")%>

						<%Else%>

						<table ID="Table2">
						<tr><td width="65%"></td>
						<td width="35%" align=right><img src="UWMedicine.gif"></td></tr>
						<tr><td></td>
						<td align=right><i><b style='mso-bidi-font-weight:normal'><istyle='mso-bidi-font-style:normal'><span style='font-size:16.0pt;font-family:
"Franklin Gothic Medium";mso-fareast-font-family:"Times New Roman";mso-bidi-font-family:
"Times New Roman";mso-ansi-language:EN-US;mso-fareast-language:EN-US;
mso-bidi-language:AR-SA'>Department of Surgery</span></i></b></td></tr>
						<tr>
						<tr></tr>
						<td></td>
						<td><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span></td></tr>
						<tr><td><%=FormatDateTime(Date,1)%></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Box 356175<br>Seattle, WA 98195-6175</span></td>
						</tr>
						<tr><td></td>
						<td><span style='font-size:9.0pt;font-family:"Lucida Sans Unicode"'>Phone: (206)598-5277<br>Fax: (206)598-3425</span></td>
						</tr>
						</table>

						<br><%=objRS("FirstName")&" "& objRS("LastName")%>
						<br><%=objRS("Address")&" "&objRS("Address2")%>
						<br><%=objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")%>
						<br>
						<br>
						<br>Dear <%If objRS("Gender")="M" then Response.write "Mr. " else if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>,
						<br>
						<form action="letterWorkupSchedulePatient.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
						<input type="hidden" name="Action" value="Update" >
						<br>This letter is to confirm your appointments at the University of Washington Medical Center for pre-lung transplant testing.
						This letter contains important information.
						<br>Please read each section carefully, and call if you have questions.
						You may park in the Patient and Visitors' Parking Lot (Triangle Parking Garage) adjacent to the hospital. Remember to have your parking
						validated before you leave the medical center. If you need directions to the locations of any of your appointments, you can go to the
						Information Desk in the main lobby on the 3rd floor of the medical center.
						<br>
						<br>Please note the important dietary restrictions and special instructions for each day.
						<br>
						<br>


						<br>To cancel or reschedule your appointment, please contact the Pre-Lung Transplant Office at 206-598-5705.
						Transplant related appointments are always made and changed through the transplant office.
						<br>
						<br>Thank you for choosing the University of Washington for your medical care.  We look forward to seeing you.
						<br>
						<br>Sincerely,
						<br>
						<br>
						<br>
						<br>UW Medicine Lung Transplant Team
						<br>
						<br>
						<p style="page-break-before: always">
						Patient Name: <%=objRS("FirstName")&" "& objRS("LastName")%>
						<br>
						U#: <%=objRS("HospitalNum")%>
						<center><b><u><font size=+1>LUNG TRANSPLANT EVALUATION</b></u></font></center>
						<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select Other, Study, StudyDate, comments, TimeOfStudy=RIght(Convert(varchar, StudyTime, 0),7) from LungAdditionalStudies where LocationLocal=0 and StudyNeeded=1 and ReceivedDate is Null and StudyDate>GetDate() and (ReferralID =" & Request.QueryString("Referral")&") order by StudyDate, StudyTime", Oconn, 1, 3
						%>

						<br><textarea align="left" rows=40 cols=100 name="txtComments" ID="Textarea1">

						<%if Not objRS1.EOF then PreviousDate=objRS1("StudyDate")
						response.write vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab

						Do While Not objRS1.EOF
						%>

						<%if objRS1("Study")="CT Non-Contrast Chest" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" CT non-contrast scan of chest, Radiology Department, 2nd floor. NO FOOD 4 HOURS PRIOR TO SCAN; CLEAR LIQUIDS ONLY."
							Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&"  CT non-contrast scan of chest, Radiology Department, 2nd floor. NO FOOD 4 HOURS PRIOR TO SCAN; CLEAR LIQUIDS ONLY."
							End if
						end If%>

						<%if objRS1("Study")="CT Chest" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" CT scan of chest, Radiology Department, 2nd floor. NO FOOD 4 HOURS PRIOR TO SCAN; CLEAR LIQUIDS ONLY."
							Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" CT scan of chest, Radiology Department, 2nd floor. NO FOOD 4 HOURS PRIOR TO SCAN; CLEAR LIQUIDS ONLY."
							End If
						end If%>
						<%if objRS1("Study")="CT Sinus" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" CT scan of sinuses, Radiology Department, 2nd floor."
							Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" CT scan of sinuses, Radiology Department, 2nd floor."
							End if
						end If%>
						<%if objRS1("Study")="CT Abdomen" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Abdominal CT, Radiology Department, 2nd floor."
							Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Abdominal CT, Radiology Department, 2nd floor."
							End if
						end If%>
						<%if objRS1("Study")="US Abdomen" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Abdominal ultrasound, Radiology Department, 2nd floor."
							Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Abdominal ultrasound, Radiology Department, 2nd floor."
						End if
						end If%>
						<%if objRS1("Study")="CXR" then
							if objRS1("StudyDate")=Previousdate then
							response.write vvbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Go to Radiology Department, 2nd floor, and get a chest x-ray prior to your appointment with Dr.Mulligan."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vvbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Go to Radiology Department, 2nd floor, and get a chest x-ray prior to your appointment with Dr.Mulligan."
						End if
						end If%>
						<%if objRS1("Study")="Dexascan" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Bone densitometry (DEXA), Roosevelt Clinic, 2nd floor. The Roosevelt Clinic is located about a mile from UWMC. Enclosed is a map with directions to that clinic."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Bone densitometry (DEXA), Roosevelt Clinic, 2nd floor. The Roosevelt Clinic is located about a mile from UWMC. Enclosed is a map with directions to that clinic."
						End if
						end If%>
						<%if objRS1("Study")="VQScan" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" VQ scan, Radiology Department, 2nd floor."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" VQ scan, Radiology Department, 2nd floor."
						End if
						end If%>
						<%if objRS1("Study")="PFTs" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Pulmonary function tests, PFT Diagnostic Lab, Room EC-236, 2nd floor."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Pulmonary function tests, PFT Diagnostic Lab, Room EC-236, 2nd floor."
						End if
						end If%>
						<%if objRS1("Study")="ABG-room air" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Arterial blood gases, PFT Diagnostic Lab, Room EC-236, 2nd floor."
							Else
							response.write vbCrLf&vbCrLf&"<hr><u>"&FormatDateTime(objRS1("StudyDate"),1)&"</u>"
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Arterial blood gases, PFT Diagnostic Lab, Room EC-236, 2nd floor."
						End if
						end If%>
						<%if objRS1("Study")="6 Minute Walk" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" 6-Minute walk tests, Medicine Specialties Clinic, 3rd floor. Ask for the Respiratory Therapist."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" 6-Minute walk tests, Medicine Specialties Clinic, 3rd floor. Ask for the Respiratory Therapist."
						End if
						end If%>

						<%if objRS1("Study")="ECHO" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Echocardiogram, Regional Heart Center, 3rd floor (Main Lobby). When you are finished with your echocardiogram, tell the technician you need to get an EKG done."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Echocardiogram, Regional Heart Center, 3rd floor (Main Lobby). When you are finished with your echocardiogram, tell the technician you need to get an EKG done."
						End if
						end If%>
						<%if objRS1("Study")="EKG" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Go to Regional Heart Center, 3rd floor (Main Lobby), and get an EKG done. These are not scheduled for a particular time."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Go to Regional Heart Center, 3rd floor (Main Lobby), and get an EKG done. These are not scheduled for a particular time."
						End if
						end If%>
						<%if objRS1("Study")="Cardio" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Dr. Douglas Stewart, Cardiology Clinic, Regional Heart Center, 3rd floor (Main Lobby). At this time, you will be scheduled for your heart catheterization."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Dr. Douglas Stewart, Cardiology Clinic, Regional Heart Center, 3rd floor (Main Lobby). At this time, you will be scheduled for your heart catheterization."
						End if
						end If%>
						<%if objRS1("Study")="Cardiac Stress" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Cardiac Stress"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Cardiac Stress"
						End if
						end If%>
						<%if objRS1("Study")="HeartCath" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" "&objRS1("Comments")&" heart catheterization, Cardiac Cath Lab. The cardiac nurse will call you prior to your heart cath with directions and instructions. She can be reached at (206) 598-7316."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" "&objRS1("Comments")&" heart catheterization, Cardiac Cath Lab. The cardiac nurse will call you prior to your heart cath with directions and instructions. She can be reached at (206) 598-7316."
						End if
						end If%>
						<%if objRS1("Study")="MyocardialPerf" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Myocardial perfusion"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Myocardial perfusion"
						End if
						end If%>
						<%if objRS1("Study")="Carotid Artery Duplex" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Carotid artery duplex, Vascular Diagnostic Lab, 1st floor (New Surgery Pavilion)."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Carotid artery duplex, Vascular Diagnostic Lab, 1st floor (New Surgery Pavilion)."
						End if
						end If%>
						<%if objRS1("Study")="TxLabs" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Stop by the Blood Draw Lab, located on the 3rd floor (next to the Cascade Elevators), and get your lab work done."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Stop by the Blood Draw Lab, located on the 3rd floor (next to the Cascade Elevators), and get your lab work done."
						End if
						end If%>
						<%if objRS1("Study")="24hrUrine" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Stop by the Medicine Specialties Clinic and have the Pulmonary Medical Assistant give you containers/instructions to obtain a 24-hour urine collection."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Stop by the Medicine Specialties Clinic and have the Pulmonary Medical Assistant give you containers/instructions to obtain a 24-hour urine collection."
						End if
						end If%>
						<%if objRS1("Study")="NicotineMetabolites" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Nicotine Metabolites"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Nicotine Metabolites"
						End if
						end If%>
						<%if objRS1("Study")="Colonoscopy" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Colonoscopy"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Colonoscopy"
						End if
						end If%>
						<%if objRS1("Study")="PAPSmear" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Pap smear"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Pap smear"
						End if
						end If%>
						<%if objRS1("Study")="Mammogram" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Mammogram"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Mammogram"
						End if
						end If%>
						<%if objRS1("Study")="PPD" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" PPD (skin tests), Medicine Specialties Clinic Nurse, 3rd floor. At this time, the nurse will give you a time to return on   to have your arm checked."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" PPD (skin tests), Medicine Specialties Clinic Nurse, 3rd floor. At this time, the nurse will give you a time to return on   to have your arm checked."
						End if
						end If%>
						<%if objRS1("Study")="Dental" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Dental check"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Dental check"
						End if
						end If%>
						<%if objRS1("Study")="LEVenousDuplex" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Lower extremity venous exam, Vascular Diagnostic Lab, 1st floor (New Surgery Pavilion)."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Lower extremity venous exam, Vascular Diagnostic Lab, 1st floor (New Surgery Pavilion)."
						End if
						end If%>
						<%if objRS1("Study")="HepBVaccination" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Hepatitis B vaccination"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Hepatitis B vaccination"
						End if
						end If%>
						<%if objRS1("Study")="24hpHMonitor" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Jim Sillary, Swallowing Center, New Surgery Pavilion, 3rd floor. Jim Sillary will send information and directions regarding this test. He can be reached at (206)598-7350."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Jim Sillary, Swallowing Center, New Surgery Pavilion, 3rd floor. Jim Sillary will send information and directions regarding this test. He can be reached at (206)598-7350."
						End if
						end If%>
						<%if objRS1("Study")="Esophagram" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Esophagram "&objRS1("Comments")&", Radiology Department, 2nd floor. NO FOOD AFTER MIDNIGHT; YOU MAY HAVE SMALL SIPS OF WATER WITH MEDICATIONS. NO GUM."
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Esophagram "&objRS1("Comments")&", Radiology Department, 2nd floor. NO FOOD AFTER MIDNIGHT; YOU MAY HAVE SMALL SIPS OF WATER WITH MEDICATIONS. NO GUM."
						End if
						end If%>
						<%if objRS1("Study")="UpperGI" then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Upper GI"
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&" Upper GI"
						End if
						end If%>
						<%if Len(objRS1("Other"))>0 then
							if objRS1("StudyDate")=Previousdate then
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&objRS1("Other")
						Else
							response.write vbCrLf&vbCrLf&vbformfeed&FormatDateTime(objRS1("StudyDate"),1)&vbVerticalTab
							response.write vbCrLf&vbCrLf&objRS1("TimeOfStudy")&VbTab&objRS1("Other")
						End if
						end If%>

						<%PreviousDate=objRS1("StudyDate")
						objRS1.MoveNext
						Loop%>
						</textarea>
						<%objRS1.Close
						Set objRS1 = Nothing%>

						<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					adVarChar = 200
					adDate = 7


					'Our ConsultDate field
        				objRS1.Fields.Append "ConsultDate", adDate, 50

					'Our ConsultTime field
        				objRS1.Fields.Append "ConsultTime", adDate, 50

					'Our ConsultWith field
        				objRS1.Fields.Append "ConsultWith", adVarChar, 50

        			'Our ConsultText field
        				objRS1.Fields.Append "ConsultText", adVarChar, 5000


					'Open the recordset
					objRS1.Open%>

						<%Set objRS2 = Server.CreateObject("ADODB.Recordset")
						objRS2.Open "Select *  from WorkupLung Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

						If objRS2("SocialWorkNA") and objRS2("SocialWorkDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("SocialWorkDate")
							objRS1("ConsultTime") = objRS2("SocialWorkTime")
							objRS1("ConsultWith") = objRS2("SocialWorkWith")
							objRS1("ConsultText") = ", Social Worker. Check in at the Social Worker Office, Roome CC-512 (take the Pacific Elevators to the 5th floor; that office is located directly off the elevators). You will need to bring the member(s) of your support group with you to this appointment."
						ENd If
						If objRS2("FinNA") and objRS2("FinDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("FinDate")
							objRS1("ConsultTime") = objRS2("FinTime")
							objRS1("ConsultWith") = objRS2("FinWith")
							objRS1("ConsultText") = ", Financial Counselor, Room BB-306 (3rd floor)."
						ENd If
						If objRS2("NutritionNA") and objRS2("NutritionDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("NutritionDate")
							objRS1("ConsultTime") = objRS2("NutritionTime")
							objRS1("ConsultWith") = objRS2("NutritionWith")
							objRS1("ConsultText") = ", Nutrition Clinic, 7 East (take the Pacific Elevators to the 7th floor; turn right)."
						ENd If
						If objRS2("ThoSurgNA") and objRS2("ThoSurgDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("ThoSurgDate")
							objRS1("ConsultTime") = objRS2("ThoSurgTime")
							objRS1("ConsultWith") = objRS2("ThoSurgWith")
							objRS1("ConsultText") = ", Transplant Surgeon, Thoracic Surgery Clinic. The Thoracic Surgery Clinic is located in the New Surgery Pavilion,  3rd floor (Surgeical Specialties Center)."
						ENd If
						If objRS2("OsteoNA") and objRS2("OsteoDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("OsteoDate")
							objRS1("ConsultTime") = objRS2("OsteoTime")
							objRS1("ConsultWith") = objRS2("OsteoWith")
							objRS1("ConsultText") = ", Metabolic Bone Disease Clinic, Medicine Specialties Clinic, 3rd floor."
						ENd If
						If objRS2("RePulmNA") and objRS2("RePulmDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("RePulmDate")
							objRS1("ConsultTime") = objRS2("RePulmTime")
							objRS1("ConsultWith") = objRS2("RePulmWith")
							objRS1("ConsultText") = ", Pulmonary Clinic, Medicine Specialties Clinic, 3rd floor."
						ENd If
						If objRS2("ClassNA") and objRS2("ClassDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("ClassDate")
							objRS1("ConsultTime") = objRS2("ClassTime")
							objRS1("ConsultWith") = objRS2("ClassWith")
							objRS1("ConsultText") = "Lung Transplant Education Class, Plaza Cafeteria Conference Room, 1st floor (the conference rooms are located across from the eating area). You will need to bring the member(s) of your support group with you to this class."
						ENd If
						If objRS2("OtherNA") and objRS2("OtherDate")>Date() then
							objRS1.AddNew
							objRS1("ConsultDate") = objRS2("OtherDate")
							objRS1("ConsultTime") = objRS2("OtherTime")
							objRS1("ConsultWith") = objRS2("OtherWith")
							objRS1("ConsultText") = objRS2("OtherConsult")
						ENd If

						If not objRS1.EOF  then
								objRS1.Sort = "ConsultDate Asc, ConsultTime Asc"

								objRS1.MoveFirst%>
						<br><textarea align="left" rows=30 cols=100 name="txtConsultComments" ID="Textarea2">
								<%Do While not objRS1.EOF

								response.write vbCrLf&vbCrLf&FormatDateTime(objRS1("ConsultDate"),1)&" at "&objRS1("ConsultTime")
								response.write vbCrLf&objRS1("ConsultWith")&objRS1("ConsultText")

								objRS1.MoveNext
								Loop%>
						</textarea>

						<%End If%>


						<%objRS1.Close
						Set objRS1 = Nothing
						objRS2.Close
						Set objRS2 = Nothing%>


						<br><br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1">
						</form>

				<%End If

				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
