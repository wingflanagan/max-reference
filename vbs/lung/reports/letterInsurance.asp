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
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim oConn
					Dim objParm1
					Dim strValues
					Dim strSQL
					Dim objCmd
					Dim strSQL1
					Dim oRS2
					Dim oRS3
					Dim oRS4
					Dim objParm
					Dim objParm2
					Dim icounter
					Dim adCmdText
					Dim oRS1
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim txOrgan,p1,p2

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1



' *******************************************************************************************************
' * Step1: Display the letter for insurance screen
' *******************************************************************************************************
					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm1 = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qInsuranceForm"
					objCmd.CommandType = adCmdStoredProc

					objParm1.Name = "inID"
					objParm1.Type = adInteger
					objParm1.Direction = adParamInput
					objParm1.Value = Request.QueryString("inID")
					objCmd.Parameters.Append objParm1

					Set objRS = objCmd.Execute



					If not objRS.EOF then



					Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select * from PreTxLungClinical Where (PatientID =" & objRS("PatientID")&") order by ReferralID desc ", oConn, 1, 3

                    Set oRS2 = Server.CreateObject("ADODB.Recordset")
					oRS2.Open "Select * from LungCommitteeConf Where (ReferralID =" & oRS1("ReferralID")&") order by Committee desc ", oConn, 1, 3

                    Set oRS3 = Server.CreateObject("ADODB.Recordset")
					oRS3.Open "Select * from LungPFTs Where (PatientID =" & objRS("PatientID")&") order by TestDate desc ", oConn, 1, 3

                    Set oRS4 = Server.CreateObject("ADODB.Recordset")
					oRS4.Open "Select * from PatientDemographic Where PatientID = " & objRS("PatientID"), oConn, 1, 3

                    Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "LetterLungPatient"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = oRS1("ReferralID")

					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute

					If oRS4("PatientType") = "Lung&Heart" Then
						txOrgan = "heart/lung"
					Else
						txOrgan = "lung"
					End If

					If objRS("Gender")="F" Then
						p1 = "Ms. " & objRS("LastName")
						p2 = "Her"
					Else
						p1 = "Mr. " & objRS("LastName")
						p2 = "His"
					End If
                    %>
						<p>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>

						</tr>
						</table>
						<hr>
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><td width="65%">Date: <%=Date%>
						    <br />
						    <br /><span style='font-size:12.0pt;font-family:"Arial"'>Payor Name: <%=objRS("GroupName")&" "&objRS("PlanName")%>
						    <br />Network: <%=objRS("NetworkName")%>
						    <br />Policy#: <%=objRS("PolicyID")%>
						    <%if len(objRS("GroupID"))>0 then response.write "<br>Group#: "&objRS("GroupID")%>
						    <%if Len(objRS("SubName"))>0 then response.write "<br>Subscriber: "&objRS("SubName")%>
						    <%if Len(objRS("Relationship"))>0 then response.write "<br>Subscriber Relationship to Patient: "&objRS("Relationship")%>
						    <%if Len(objRS("SubEmployer"))>0 then response.write "<br>Subscriber Employer: "&objRS("SubEmployer")%>
						    <br />
						    <br />Attention: <%=objRS("CaseManager")%>
						    <br />Phone: <%=objRS("AuthPhone")%>
						    <br />Fax: <%=objRS("Fax")%>
						    <br />
						    <br />RE: <%=objRS("FirstName")&" "& objRS("MiddleName")&" "& objRS("LastName")%>
						    <br />DOB: <%=objRS("DOB")%>
						    </td>
							<td width="35%">

							<br /><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Financial Counseling Office<o:p></o:p></span></b>
							<br /><b style='mso-bidi-font-weight:normal'><span
							style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Lung Transplant Program<o:p></o:p></span></b>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>University of Washington Medical Center</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>1959 NE Pacific Street</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Box 356175</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Seattle, WA 98195-6175</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Phone: 206-598-1444</span>
							<br /><span style='font-size:12.0pt;font-family:"Lucida Sans Unicode"'>Fax: 206-598-6179</span>
							<br />
							<br />
							<br />
							<br />
							<br />
							<br />
							</td>
						</tr>


						</table>
						<form action="LetterInsurance.asp?inID=<%=Request.QueryString("inID")%>" method=post name=frmDisplay ID="Form2">
						<input type="hidden" name="Action" value="Update" >

						<span style='font-size:12.0pt;font-family:"Arial"'>
						Dear Medical Director,
						<br>
						<br><%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("FirstName")&" "&objRS("LastName")%> is a <%=Round((Date()-objRS("DOB"))/365.25,0)%> year old <%If objRS("Gender")="M" then Response.write "male "%><%if objRS("Gender")="F" then Response.Write "female "%>
						with <%=Lcase(oRS1("PrimDx"))%>. Dr. <%=objRS2("ReferrerFName")&" "& objRS2("ReferrerLName")%> referred <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> to the University of Washington Medical Center (UWMC)
						for <%=txOrgan%> transplant evaluation.<br>
						<br><%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> has completed a comprehensive pre-<%=txOrgan%> transplant evaluation. The UW Medicine Lung Transplant Recipient Selection Committee has accepted
						<%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> for placement on the waiting list. This letter is being written to request coverage for
						<%if not oRS2.EOF then %>
						<%If oRS2("OrganSubType")="Bilateral" then Response.write "bilateral" else if (oRS2("OrganSubType")="Left or bilateral" or oRS2("OrganSubType")="Right or bilateral" or oRS2("OrganSubType")="All") then Response.write "single and bilateral" else Response.write "single"%>
						<%end If %>
						&nbsp;<%=txOrgan%> transplant and the lifetime medical care and medications required after the transplant.  <%=p1%>'s ICD-10 diagnosis code is
						<%If Request.Form("Action") = "Update" Then%>
							<%If Len(Request.Form("primDx"))>0 then response.Write Request.Form("primDx")%>.
						<%else%>
						    <input type=text size=50 name=primDx value="<%=oRS1("PrimDx")%>">.
						<%end If%>
						&nbsp;The CPT codes for <%=lcase(p2)%>&nbsp;<%=txOrgan%> transplant surgery include <%Response.Write "32850 - Donor Pneumonectomy, 32855 - Backbench Standard Prep of Donor Lung"
						If oRS2("OrganSubType")="Bilateral" Then
							Response.Write ", 32853 - Double w/o CPB, 32854 - Double w CPB, and 32856 -  Bilateral"
						ElseIf oRS2("OrganSubType")="Left or bilateral" or oRS2("OrganSubType")="Right or bilateral" or oRS2("OrganSubType")="All" Then
							Response.Write ", 32851 - Single w/o CPB, 32852 - Single w CPB, , 32853 - Double w/o CPB, 32854 - Double w CPB, and 32856 -  Bilateral"
						Else
							Response.Write ", 32851 - Single w/o CPB, and 32852 - Single w CPB"
						End If
						If oRS4("PatientType") = "Lung&Heart" Then Response.Write ", 33935 - Heart/Lung Transplant"
						%>.
						<br>
						<%if not oRS3.EOF then%>
						<br><%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%> had pulmonary function studies measured on <%=oRS3("TestDate")%> which revealed the following:
						<%if len(oRS3("FVCPre"))>0 then response.write "FVC of "& oRS3("FVCPre")&" liters" %><%if len(oRS3("FVCPrePercent"))>0 then response.write " ("& oRS3("FVCPrePercent")&"% of predicted)" %>
						<%if len(oRS3("FEV1Pre"))>0 then response.write ", FEV1 of "& oRS3("FEV1Pre")&" liters" %><%if len(oRS3("FEV1PrePercent"))>0 then response.write " ("& oRS3("FEV1PrePercent")&"% of predicted)" %>
						<%if len(oRS3("FEV1FVCPre"))>0 then response.write ", FEV1/FVC of "& oRS3("FEV1FVCPre")&" liters" %><%if len(oRS3("FEV1FVCPrePercent"))>0 then response.write " ("& oRS3("FEV1FVCPrePercent")&"% of predicted)" %>
						<%if len(oRS3("VC"))>0 then response.write ", VC of "& oRS3("VC")&" liters" %><%if len(oRS3("VCPercent"))>0 then response.write " ("& oRS3("VCPercent")&"% of predicted)" %>
						<%if len(oRS3("TLC"))>0 then response.write ", TLC of "& oRS3("TLC")&" liters" %><%if len(oRS3("TLCPercent"))>0 then response.write " ("& oRS3("TLCPercent")&"% of predicted)" %>
						<%if len(oRS3("RV"))>0 then response.write ", RV of "& oRS3("RV")&" liters" %><%if len(oRS3("RVPercent"))>0 then response.write " ("& oRS3("RVPercent")&"% of predicted)" %>
						<%if len(oRS3("DLCO"))>0 then response.write ", DLCO of "& oRS3("DLCO")&" liters" %><%if len(oRS3("DLCOPercent"))>0 then response.write " ("& oRS3("DLCOPercent")&"% of predicted)" %>
						<%if len(oRS3("DLCOVA"))>0 then response.write ", DLCOVA of "& oRS3("DLCOVA")&" liters" %><%if len(oRS3("DLCOVAPercent"))>0 then response.write " ("& oRS3("DLCOVAPercent")&"% of predicted)" %>.
						<%end If %>
						<br><br><%=p2%> activity level is significantly limited by <%If objRS("Gender")="M" then Response.write "his "%> <%if objRS("Gender")="F" then Response.Write "her "%>pulmonary condition. <%If objRS("Gender")="M" then Response.write "He "%> <%if objRS("Gender")="F" then Response.Write "She "%>has an adequate support system and has demonstrated compliance with
						<%If objRS("Gender")="M" then Response.write "his "%> <%if objRS("Gender")="F" then Response.Write "her "%> current care regimen.
						<br />
						<br>Please review the enclosed information and determine <%If objRS("Gender")="M" then Response.write "Mr. "%> <%if objRS("Gender")="F" then Response.Write "Ms. "%> <%=objRS("LastName")%>'s insurance benefits for
						<% if not oRS2.EOF then %>
						<%If oRS2("OrganSubType")="Bilateral" then Response.write "bilateral" else if (oRS2("OrganSubType")="Left or bilateral" or oRS2("OrganSubType")="Right or bilateral" or oRS2("OrganSubType")="All") then Response.write "single and bilateral" else Response.write "single"%>
						<%End If %>
						&nbsp;<%=txOrgan%> transplantation and the lifetime medical care and medications required after the transplant.
						If you need any additional information, please feel free to contact us.

						<br>
						<br>Sincerely,
						<br><img src="../images/Mulligan Signature.jpg">
						<br>Michael S. Mulligan, MD
						<br><i>Lung Transplant Team</i>
						<br><i>University of Washington Medical Center</i>
						<br>
						<br>cc: Kim Hoffman, MN, RN
						<br>cc: UW Medicine Financial Services
						<%If Request.Form("Action") <> "Update" Then%>
							<br><br><input type=submit name=btnSubmit value="Print Preview" ID="Submit1"></form>
						<%end If%>
				<%
				    objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing

				oRS1.Close
				Set oRS1 = Nothing
				oRS2.Close
				Set oRS2 = Nothing
				oRS3.Close
				Set oRS3 = Nothing
				oRS4.Close
				Set oRS4 = Nothing
				End If

				'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					Set objParm1 = Nothing
					Set objCmd = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
