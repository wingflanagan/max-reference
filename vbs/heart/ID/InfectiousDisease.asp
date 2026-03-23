<%Option Explicit%>
<html>
<head>
<title>MAX Infectious Disease</title>
<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
</head>
<body bgcolor=white>
<!--#INCLUDE VIRTUAL="/vbs/common/validateDate.js"-->
		<table border="0" cellpadding="0" cellspacing="0">
					<%
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim conn_max
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim MindRS1
					Dim MindRS
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim conn_mind,conn_mindh
					Dim PatientID,MRN,rs
					PatientID = Request.QueryString("ID")
					Function newstr(str)
						newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set conn_max = Server.CreateObject("ADODB.connection")
					conn_max.open Session("conn_max")

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")

					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")
					Set objCmd2.ActiveConnection = conn_max
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc
					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2
					Set objRS2 = objCmd2.Execute
					MRN = "U"&Replace(objRS2("HospitalNum"),"-","")
					%>
			<tr>
				<td valign="top" width="597">
					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")&" "&Left(objRS2("MiddleName"),1)%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
				<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = conn_max.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("HeartFullAccess")
					UserRS.Close
					Set UserRS=Nothing


' *******************************************************************************************************
' * Step1: Display the ID data of a selected recipient from scroll bar
' *******************************************************************************************************

			If Request.Form("Action") = "Update" Then
					adCmdText = 1

					If Len(Request.Form("txtEBVTxID")) > 0 Then
						Set objRS4 = conn_max.Execute("Select TxDate,TxID from HeartTransplants where TxID = " & Request.Form("txtEBVTxID"))
					End If


					If Request.Form("txtEBVPostTxTreat") = "Yes" and Len(Request.Form("txtEBVTxID")) > 0 Then
					    Set objRS1 = conn_max.Execute("Select * from IDReviewEBVProtocol where PatientID = " & Request.QueryString("ID") & " and organ= 'Heart' and TxID = " & Request.Form("txtEBVTxID"))
						If objRS1.EOF Then
							conn_max.Execute("Insert into IDReviewEBVProtocol (PatientID,TxID,Organ,TxDate,Week2DueDate,Week4DueDate,Week6DueDate,Week8DueDate,Week10DueDate,Month3DueDate,Month4DueDate,Month5DueDate,Month6DueDate,Month9DueDate,Month12DueDate,Done)" & _
							" Values ('" & Request.QueryString("ID") & "','" & Request.Form("txtEBVTxID") & "','Heart','" &objRS4("TxDate")& "','" & objRS4("TxDate")+14& "','" &DateAdd("d",28,objRS4("TxDate"))&"','" &DateAdd("d",42,objRS4("TxDate"))&"','" &DateAdd("d",56,objRS4("TxDate"))&"','" &DateAdd("d",70,objRS4("TxDate"))&"','" &DateAdd("m",3,objRS4("TxDate"))&"','" &DateAdd("m",4,objRS4("TxDate"))&"','" &DateAdd("m",5,objRS4("TxDate"))&"','" &DateAdd("m",6,objRS4("TxDate"))&"','" &DateAdd("m",9,objRS4("TxDate"))&"','" &DateAdd("m",12,objRS4("TxDate"))&"',0)")
						ElseIf objRS1("Done") Then
							conn_max.Execute("UPDATE IDReviewEBVProtocol SET Done = 0 Where PatientID = '"& Request.QueryString("ID") &"' and organ= 'Heart' And TxID = '"& Request.Form("txtEBVTxID")&"' ")
						End If
					End If
					If Request.Form("txtEBVPostTxTreat") = "No" Then
						conn_max.Execute("UPDATE IDReviewEBVProtocol SET Done = 1 WHERE PatientID = '"& Request.QueryString("ID") & "' and organ = 'Heart' And TxID = '"&Request.Form("txtEBVTxID")&"' ")
					End If

					If Len(Request.Form("txtTxID")) > 0 Then
						Set objRS4 = conn_max.Execute("Select TxDate,TxID from HeartTransplants where TxID = " & Request.Form("txtTxID"))
					End If

					If Request.Form("txtHighRiskDonorViral") = "Yes" and Len(Request.Form("txtTxID")) > 0 Then
					    Set objRS1 = conn_max.Execute("Select * from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID") & " and TxID = " & Request.Form("txtTxID"))
						If objRS1.EOF Then
							conn_max.Execute("Insert into IDReviewHighRiskDonors (PatientID,TxID,Organ,TxDate,Removed)" & _
							" Values (" & Request.QueryString("ID") & "," & Request.Form("txtTxID") & ",'Heart','" & objRS4("TxDate") & "',0)")
						ElseIf objRS1("Removed") Then
							conn_max.Execute("UPDATE IDReviewHighRiskDonors SET Removed = 0 Where TxID = " & Request.Form("txtTxID"))
						End If
						conn_max.Execute("UPDATE HeartTransplants SET LHighRiskDonorViral = 'Yes' WHERE TxID = " &Request.Form("txtTxID"))
					End If

					If Request.Form("txtHighRiskDonorViral") = "No" Then
						conn_max.Execute("UPDATE IDReviewHighRiskDonors SET Removed = 1 WHERE PatientID = " & Request.QueryString("ID") & " And Organ = 'Heart'")
						If Len(Request.Form("txtTxID")) > 0 Then conn_max.Execute("UPDATE HeartTransplants SET LHighRiskDonorViral = 'No' WHERE TxID = " & Request.Form("txtTxID"))
					End If

					'Start building the SQL string to update insurance table
					strSQL = "UPDATE IDClinical SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "'"

					strSQL = strSQL & ", TBDx = '"& Cstr(Request.Form("txtTBDx")) & "'"
					strSQL = strSQL & ", Granulomatous = '"& Cstr(Request.Form("txtGranulomatous")) & "'"
					strSQL = strSQL & ", HxInfections = '"& Cstr(Request.Form("txtHxInfections")) & "'"
					strSQL = strSQL & ", ToInfectLocation = '"& Cstr(Request.Form("txtToInfectLocation")) & "'"
					strSQL = strSQL & ", TBExpose = '"& Cstr(Request.Form("txtTBExpose")) & "'"
					strSQL = strSQL & ", PPDSkin = '"& Cstr(Request.Form("txtPPDSkin")) & "'"
					If Len(Request.Form("txtPPDSkinDate"))=0 Then
						strSQL = strSQL & ", PPDSkinDate = Null"
					Else
						strSQL = strSQL & ", PPDSkinDate = '"
						strSQL = strSQL & Cstr(Request.Form("txtPPDSkinDate")) & "'"
					End If
					strSQL = strSQL & ", PPDSkinResult = '"& Cstr(Request.Form("txtPPDSkinResult")) & "'"
					strSQL = strSQL & ", PPDSkinDetail = '"& Cstr(Request.Form("txtPPDSkinDetail")) & "'"
					strSQL = strSQL & ", OtherID = '"& Cstr(Request.Form("txtOtherID")) & "'"
					strSQL = strSQL & ", Quantiferon = '"& Cstr(Request.Form("txtQuantiferon")) & "'"
					strSQL = strSQL & ", TSpotTB = '"& Cstr(Request.Form("txtTSpotTB")) & "'"
					If Len(Request.Form("txtSerologyDate"))=0 Then
						strSQL = strSQL & ", SerologyDate = Null"
					Else
						strSQL = strSQL & ", SerologyDate = '"& Cstr(Request.Form("txtSerologyDate")) & "'"
					End If

					strSQL = strSQL & ", HIVScreening = '" & Cstr(Request.Form("txtHIVScreening")) & "'"
					strSQL = strSQL & ", HIVWBlot = '"& Cstr(Request.Form("txtHIVWBlot")) & "'"
					strSQL = strSQL & ", CMVAb = '"& Cstr(Request.Form("txtCMVAb")) & "'"
					strSQL = strSQL & ", CMVIgG = '"& Cstr(Request.Form("txtCMVIgG")) & "'"
					strSQL = strSQL & ", CMVIgM = '" &Cstr(Request.Form("txtCMVIgM")) & "' "
					strSQL = strSQL & ", HAV = '" &Cstr(Request.Form("txtHAV")) & "'"
					strSQL = strSQL & ", COVIDAb = '" &Cstr(Request.Form("txtCOVIDAb")) & "'"
					strSQL = strSQL & ", HBcAb = '" &Cstr(Request.Form("txtHBcAb")) & "'"
					strSQL = strSQL & ", HBsAg = '" &Cstr(Request.Form("txtHBsAg")) & "'"
					strSQL = strSQL & ", HBsAb = '" &Cstr(Request.Form("txtHBsAb")) & "'"
					strSQL = strSQL & ", HBaT = '" &Cstr(Request.Form("txtHBaT")) & "'"
					strSQL = strSQL & ", HBeAg = '" &Cstr(Request.Form("txtHBeAg")) & "'"
					strSQL = strSQL & ", HBPCR = '" &Cstr(Request.Form("txtHBPCR")) & "'"
					strSQL = strSQL & ", HCAb = '" &Cstr(Request.Form("txtHCAb")) & "'"
					strSQL = strSQL & ", HCVRNA = '" &Cstr(Request.Form("txtHCVRNA")) & "'"
					strSQL = strSQL & ", EBVIgG = '" &Cstr(Request.Form("txtEBVIgG")) & "'"
					strSQL = strSQL & ", EBVIgM = '" &Cstr(Request.Form("txtEBVIgM")) & "'"
					strSQL = strSQL & ", EBVNA = '" &Cstr(Request.Form("txtEBVNA")) & "'"
					strSQL = strSQL & ", HSV1 = '" &Cstr(Request.Form("txtHSV1")) & "'"
					strSQL = strSQL & ", HSV2 = '" &Cstr(Request.Form("txtHSV2")) & "'"
					strSQL = strSQL & ", RPR = '" &Cstr(Request.Form("txtRPR")) & "'"
					strSQL = strSQL & ", SyphEIA = '" &Cstr(Request.Form("txtSyphEIA")) & "'"
					strSQL = strSQL & ", VDRL = '" &Cstr(Request.Form("txtVDRL")) & "'"
					strSQL = strSQL & ", VDRLT = '" &Cstr(Request.Form("txtVDRLT")) & "'"
					strSQL = strSQL & ", VZV = '" &Cstr(Request.Form("txtVZV")) & "'"
					strSQL = strSQL & ", Rubella = '" &Cstr(Request.Form("txtRubella")) & "'"
					strSQL = strSQL & ", Mumps = '" &Cstr(Request.Form("txtMumps")) & "'"
					strSQL = strSQL & ", Rubeola = '" &Cstr(Request.Form("txtRubeola")) & "'"
					strSQL = strSQL & ", Toxoplasma = '" &Cstr(Request.Form("txtToxoplasma")) & "'"
					strSQL = strSQL & ", HTLV = '" &Cstr(Request.Form("txtHTLV")) & "'"
					strSQL = strSQL & ", StrongylAb = '" &Cstr(Request.Form("txtStrongylAb")) & "'"
					strSQL = strSQL & ", CoccidiCF = '" &Cstr(Request.Form("txtCoccidiCF")) & "'"
					strSQL = strSQL & ", CoccidiID = '" &Cstr(Request.Form("txtCoccidiID")) & "'"

					strSQL = strSQL & ", VaccHepA = '" &Cstr(Request.Form("txtVaccHepA")) & "'"
					If Len(Request.Form("txtVaccHepADose1"))=0 Then
						strSQL = strSQL & ", VaccHepADose1 = Null"
					Else
						strSQL = strSQL & ", VaccHepADose1 = '"&Cstr(Request.Form("txtVaccHepADose1")) & "'"
					End If
					If Len(Request.Form("txtVaccHepADose2"))=0 Then
						strSQL = strSQL & ", VaccHepADose2 = Null"
					Else
						strSQL = strSQL & ", VaccHepADose2 = '"&Cstr(Request.Form("txtVaccHepADose2")) & "'"
					End If
					If Len(Request.Form("txtVaccHepADose3"))=0 Then
						strSQL = strSQL & ", VaccHepADose3 = Null"
					Else
						strSQL = strSQL & ", VaccHepADose3 = '"&Cstr(Request.Form("txtVaccHepADose3")) & "'"
					End If

					strSQL = strSQL & ", VaccHepB = '" &Cstr(Request.Form("txtVaccHepB")) & "'"
					strSQL = strSQL & ", VaccHepBComment = '" &Cstr(Request.Form("txtVaccHepBComment")) & "'"
					If Len(Request.Form("txtVaccHepBDose1"))=0 Then
						strSQL = strSQL & ", VaccHepBDose1 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose1 = '"&Cstr(Request.Form("txtVaccHepBDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccHepBDose2"))=0 Then
						strSQL = strSQL & ", VaccHepBDose2 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose2 = '"&Cstr(Request.Form("txtVaccHepBDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccHepBDose3"))=0 Then
						strSQL = strSQL & ", VaccHepBDose3 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose3 = '"&Cstr(Request.Form("txtVaccHepBDose3")) & "'"
					End If
					If Len(Request.Form("txtVaccHepBDose4"))=0 Then
						strSQL = strSQL & ", VaccHepBDose4 = Null"
					Else
						strSQL = strSQL & ", VaccHepBDose4 = '"&Cstr(Request.Form("txtVaccHepBDose4")) & "'"
					End If

					If Len(Request.Form("txtVaccTwinrixDose1"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose1 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose1 = '"&Cstr(Request.Form("txtVaccTwinrixDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccTwinrixDose2"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose2 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose2 = '"&Cstr(Request.Form("txtVaccTwinrixDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccTwinrixDose3"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose3 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose3 = '"&Cstr(Request.Form("txtVaccTwinrixDose3")) & "'"
					End If
					If Len(Request.Form("txtVaccTwinrixDose4"))=0 Then
						strSQL = strSQL & ", VaccTwinrixDose4 = Null"
					Else
						strSQL = strSQL & ", VaccTwinrixDose4 = '"&Cstr(Request.Form("txtVaccTwinrixDose4")) & "'"
					End If

					strSQL = strSQL & ", VaccHPapillom = '" &Cstr(Request.Form("txtVaccHPapillom")) & "'"
					If Len(Request.Form("txtVaccHPapillomDose1"))=0 Then
						strSQL = strSQL & ", VaccHPapillomDose1 = Null"
					Else
						strSQL = strSQL & ", VaccHPapillomDose1 = '"&Cstr(Request.Form("txtVaccHPapillomDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccHPapillomDose2"))=0 Then
						strSQL = strSQL & ", VaccHPapillomDose2 = Null"
					Else
						strSQL = strSQL & ", VaccHPapillomDose2 = '"&Cstr(Request.Form("txtVaccHPapillomDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccHPapillomDose3"))=0 Then
						strSQL = strSQL & ", VaccHPapillomDose3 = Null"
					Else
						strSQL = strSQL & ", VaccHPapillomDose3 = '"&Cstr(Request.Form("txtVaccHPapillomDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccFlu = '" &Cstr(Request.Form("txtVaccFlu")) & "'"
					If Len(Request.Form("txtVaccFluDose1"))=0 Then
						strSQL = strSQL & ", VaccFluDose1 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose1 = '"&Cstr(Request.Form("txtVaccFluDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccFluDose2"))=0 Then
						strSQL = strSQL & ", VaccFluDose2 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose2 = '"&Cstr(Request.Form("txtVaccFluDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccFluDose3"))=0 Then
						strSQL = strSQL & ", VaccFluDose3 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose3 = '"&Cstr(Request.Form("txtVaccFluDose3")) & "'"
					End If
					If Len(Request.Form("txtVaccFluDose4"))=0 Then
						strSQL = strSQL & ", VaccFluDose4 = Null"
					Else
						strSQL = strSQL & ", VaccFluDose4 = '"&Cstr(Request.Form("txtVaccFluDose4")) & "'"
					End If



					strSQL = strSQL & ", VaccMumps = '" &Cstr(Request.Form("txtVaccMumps")) & "'"
					If Len(Request.Form("txtVaccMumpsDose1"))=0 Then
						strSQL = strSQL & ", VaccMumpsDose1 = Null"
					Else
						strSQL = strSQL & ", VaccMumpsDose1 = '"&Cstr(Request.Form("txtVaccMumpsDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccMumpsDose2"))=0 Then
						strSQL = strSQL & ", VaccMumpsDose2 = Null"
					Else
						strSQL = strSQL & ", VaccMumpsDose2 = '"&Cstr(Request.Form("txtVaccMumpsDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccMumpsDose3"))=0 Then
						strSQL = strSQL & ", VaccMumpsDose3 = Null"
					Else
						strSQL = strSQL & ", VaccMumpsDose3 = '"&Cstr(Request.Form("txtVaccMumpsDose3")) & "'"
					End If




					strSQL = strSQL & ", VaccMeningo = '" &Cstr(Request.Form("txtVaccMeningo")) & "'"
					If Len(Request.Form("txtVaccMeningoDose1"))=0 Then
						strSQL = strSQL & ", VaccMeningoDose1 = Null"
					Else
						strSQL = strSQL & ", VaccMeningoDose1 = '"&Cstr(Request.Form("txtVaccMeningoDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccMeningoDose2"))=0 Then
						strSQL = strSQL & ", VaccMeningoDose2 = Null"
					Else
						strSQL = strSQL & ", VaccMeningoDose2 = '"&Cstr(Request.Form("txtVaccMeningoDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccMeningoDose3"))=0 Then
						strSQL = strSQL & ", VaccMeningoDose3 = Null"
					Else
						strSQL = strSQL & ", VaccMeningoDose3 = '"&Cstr(Request.Form("txtVaccMeningoDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccPneumovax = '" &Cstr(Request.Form("txtVaccPneumovax")) & "'"
					If Len(Request.Form("txtVaccPneumovaxDose1"))=0 Then
						strSQL = strSQL & ", VaccPneumovaxDose1 = Null"
					Else
						strSQL = strSQL & ", VaccPneumovaxDose1 = '"&Cstr(Request.Form("txtVaccPneumovaxDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccPneumovaxDose2"))=0 Then
						strSQL = strSQL & ", VaccPneumovaxDose2 = Null"
					Else
						strSQL = strSQL & ", VaccPneumovaxDose2 = '"&Cstr(Request.Form("txtVaccPneumovaxDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccPneumovaxDose3"))=0 Then
						strSQL = strSQL & ", VaccPneumovaxDose3 = Null"
					Else
						strSQL = strSQL & ", VaccPneumovaxDose3 = '"&Cstr(Request.Form("txtVaccPneumovaxDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccPrevnar = '" &Cstr(Request.Form("txtVaccPrevnar")) & "'"
					If Len(Request.Form("txtVaccPrevnarDose1"))=0 Then
						strSQL = strSQL & ", VaccPrevnarDose1 = Null"
					Else
						strSQL = strSQL & ", VaccPrevnarDose1 = '"&Cstr(Request.Form("txtVaccPrevnarDose1")) & "'"
					End If

					strSQL = strSQL & ", VaccTetDiph = '" &Cstr(Request.Form("txtVaccTetDiph")) & "'"
					If Len(Request.Form("txtVaccTetDiphDose1"))=0 Then
						strSQL = strSQL & ", VaccTetDiphDose1 = Null"
					Else
						strSQL = strSQL & ", VaccTetDiphDose1 = '"&Cstr(Request.Form("txtVaccTetDiphDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccTetDiphDose2"))=0 Then
						strSQL = strSQL & ", VaccTetDiphDose2 = Null"
					Else
						strSQL = strSQL & ", VaccTetDiphDose2 = '"&Cstr(Request.Form("txtVaccTetDiphDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccTetDiphDose3"))=0 Then
						strSQL = strSQL & ", VaccTetDiphDose3 = Null"
					Else
						strSQL = strSQL & ", VaccTetDiphDose3 = '"&Cstr(Request.Form("txtVaccTetDiphDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccVaricella = '" &Cstr(Request.Form("txtVaccVaricella")) & "'"
					If Len(Request.Form("txtVaccVaricellaDose1"))=0 Then
						strSQL = strSQL & ", VaccVaricellaDose1 = Null"
					Else
						strSQL = strSQL & ", VaccVaricellaDose1 = '"&Cstr(Request.Form("txtVaccVaricellaDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccVaricellaDose2"))=0 Then
						strSQL = strSQL & ", VaccVaricellaDose2 = Null"
					Else
						strSQL = strSQL & ", VaccVaricellaDose2 = '"&Cstr(Request.Form("txtVaccVaricellaDose2")) & "'"
					End If

					strSQL = strSQL & ", VaccOtherName = '" &Cstr(Request.Form("txtVaccOtherName")) & "'"
					strSQL = strSQL & ", VaccOther = '" &Cstr(Request.Form("txtVaccOther")) & "'"
					If Len(Request.Form("txtVaccOtherDose1"))=0 Then
						strSQL = strSQL & ", VaccOtherDose1 = Null"
					Else
						strSQL = strSQL & ", VaccOtherDose1 = '"&Cstr(Request.Form("txtVaccOtherDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccOtherDose2"))=0 Then
						strSQL = strSQL & ", VaccOtherDose2 = Null"
					Else
						strSQL = strSQL & ", VaccOtherDose2 = '"&Cstr(Request.Form("txtVaccOtherDose2")) & "'"
					End If
					If Len(Request.Form("txtVaccOtherDose3"))=0 Then
						strSQL = strSQL & ", VaccOtherDose3 = Null"
					Else
						strSQL = strSQL & ", VaccOtherDose3 = '"&Cstr(Request.Form("txtVaccOtherDose3")) & "'"
					End If

					strSQL = strSQL & ", VaccZoster = '" &Cstr(Request.Form("txtVaccZoster")) & "'"
					If Len(Request.Form("txtVaccZosterDose1"))=0 Then
						strSQL = strSQL & ", VaccZosterDose1 = Null"
					Else
						strSQL = strSQL & ", VaccZosterDose1 = '"&Cstr(Request.Form("txtVaccZosterDose1")) & "'"
					End If

					 strSQL = strSQL & ", VaccShingrix = '" &Cstr(Request.Form("txtVaccShingrix")) & "'"
					If Len(Request.Form("txtVaccShingrixDose1"))=0 Then
						strSQL = strSQL & ", VaccShingrixDose1 = Null"
					Else
						strSQL = strSQL & ", VaccShingrixDose1 = '"&Cstr(Request.Form("txtVaccShingrixDose1")) & "'"
					End If
					If Len(Request.Form("txtVaccShingrixDose2"))=0 Then
						strSQL = strSQL & ", VaccShingrixDose2 = Null"
					Else
						strSQL = strSQL & ", VaccShingrixDose2 = '"&Cstr(Request.Form("txtVaccShingrixDose2")) & "'"
					End If



					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing



				End If

					'Set required variables
					adCmdText = 1

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = conn_max
					objCmd3.CommandText = "qIDClinical"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDPatient"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("ID")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					if objRS.EOF then
						'Start building the SQL string
						strInsert = "Insert into IDClinical (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & " "


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = conn_max
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

						Set objRS = objCmd3.Execute
					End If

					If FullAccess Then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr valign=top>
							<td><form action="infectiousDisease.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
							<input type="hidden" name="Action" value="Update" ID="Hidden1"></td>
							<td><input type="submit" name=btnSubmit value="Save"> <input Type="reset" Value="Reset"></td>
                            <td><input type=button value="Patient Letter" onclick="window.open('PatientLetter.asp?ID=<%=Request.QueryString("ID")%>')"></td>
                            <td><input type=button value="Outside Immunization FAX" onclick="window.open('OutVaccinesFax.asp?ID=<%=Request.QueryString("ID")%>')"></td>
                            <td align=right><input type=button value=Print onclick='window.print();'></input></td>
						</tr>
						</table>
					<%End If%>
					<hr>
					<font face="Arial Black">TB Assessment</font>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%" ID="Table2">


						<tr>
							<td width="10%"></td>
							<td width="25%" bgcolor="#dbdbdb">a. Prior TB Diagnosis:</td>
							<td width="15%"><input type=radio name=txtTBDx value="Yes" <% If objRS("TBDx")="Yes" Then Response.Write "CHECKED"%> ID="Radio61">Yes
								<input type=radio name=txtTBDx value="No" <% If objRS("TBDx")="No" Then Response.Write "CHECKED"%> ID="Radio62">No</td>
							<td width="50%"></td></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">b. TB Exposure:</td>
							<td ><input type=radio name=txtTBExpose value="Yes" <% If objRS("TBExpose")="Yes" Then Response.Write "CHECKED"%> ID="Radio4">Yes
								<input type=radio name=txtTBExpose value="No" <% If objRS("TBExpose")="No" Then Response.Write "CHECKED"%> ID="Radio5">No
								</td>
								<td></td>
							</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">c. PPD Skin test done:</td>
							<td ><input type=radio name=txtPPDSkin value="Yes" <% If objRS("PPDSkin")="Yes" Then Response.Write "CHECKED"%> ID="Radio7">Yes
								<input type=radio name=txtPPDSkin value="No" <% If objRS("PPDSkin")="No" Then Response.Write "CHECKED"%> ID="Radio8">No</td>
							<td><i>Date</i><br><input type=text name=txtPPDSkinDate onBlur="validate_date(this,'PPD Skin Date')" maxlength=10 size=9 value="<%=objRS("PPDSkinDate")%>" ID="Text2">
							<Select name=txtPPDSkinResult ID="Select11">
									<Option <% If objRS("PPDSkinResult")="" Then Response.Write "Selected"%>>
									<Option value="Positive" <% If objRS("PPDSkinResult")="Positive" Then Response.Write "Selected"%>>POS
									<Option value="Negative" <% If objRS("PPDSkinResult")="Negative" Then Response.Write "Selected"%>>NEG
									<Option value="Indeterminate" <% If objRS("PPDSkinResult")="Indeterminate" Then Response.Write "Selected"%>>IND
								</Select>
								<input type=text name=txtPPDSkinDetail maxlength=500 size=20 value="<%=objRS("PPDSkinDetail")%>" ID="Text1"></td>
						</tr>

					</table>
					<hr>
					<table ID="Table19">
					<tr>
							<td ><font face="Arial Black">Other Infectious Risks</font></td>
							<td></td>
					</tr>
					<tr><td>History of unusual or severe recurrent or chronic infections:</td>
						<td ><input type=radio name=txtHxInfections value="Yes" <% If objRS("HxInfections")="Yes" Then Response.Write "CHECKED"%> ID="Radio27">Yes
								<input type=radio name=txtHxInfections value="No" <% If objRS("HxInfections")="No" Then Response.Write "CHECKED"%> ID="Radio49">No
								<input type=radio name=txtHxInfections value="Unk" <% If objRS("HxInfections")="Unk" Then Response.Write "CHECKED"%> ID="Radio50">Unk</td>
					</tr>
					<tr><td>Radiology evidence of prior granulomatous disease:</td>
						<td ><input type=radio name=txtGranulomatous value="Yes" <% If objRS("Granulomatous")="Yes" Then Response.Write "CHECKED"%> ID="Radio51">Yes
								<input type=radio name=txtGranulomatous value="No" <% If objRS("Granulomatous")="No" Then Response.Write "CHECKED"%> ID="Radio64">No
								<input type=radio name=txtGranulomatous value="Unk" <% If objRS("Granulomatous")="Unk" Then Response.Write "CHECKED"%> ID="Radio65">Unk</td>
					</tr>
					<tr><td>Birth and/or residence in Africa, Middle East, South or Central America:</td>
						<td ><input type=radio name=txtToInfectLocation value="Yes" <% If objRS("ToInfectLocation")="Yes" Then Response.Write "CHECKED"%> ID="Radio66">Yes
								<input type=radio name=txtToInfectLocation value="No" <% If objRS("ToInfectLocation")="No" Then Response.Write "CHECKED"%> ID="Radio67">No
								<input type=radio name=txtToInfectLocation value="Unk" <% If objRS("ToInfectLocation")="Unk" Then Response.Write "CHECKED"%> ID="Radio68">Unk</td>
					</tr>
					<tr>
							<td colspan="2">Comments:<br><textarea rows=3 cols=70 name="txtOtherID" ID="Textarea3"><%=objRS("OtherID")%></textarea></td>
					</tr>
					<tr>
					<%
							Dim EBVDonorViral
							Dim EBVTransplantID

							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from  IDReviewEBVProtocol where PatientID = " & Request.QueryString("ID")&" and Done = '0'  and organ='Heart' ", conn_max, 1, 3

							if objRS1.EOF then
							EBVDonorViral = "No"
							EBVTransplantID= 0
							Else
							EBVDonorViral="Yes"
							EBVTransplantID= objRS1("TxID")
							End If
							%>

							<td colspan="2">Needs EBV monitoring post-tx:
							    <input type=radio name=txtEBVPostTxTreat value="Yes" <% If EBVDonorViral="Yes" Then Response.Write "CHECKED"%> ID="Radio10">Yes
								<input type=radio name=txtEBVPostTxTreat value="No" <% If EBVDonorViral="No" Then Response.Write "CHECKED"%> ID="Radio11">No
								for Transplant:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID  from HeartTransplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", conn_max, 1, 3
								%>
							<select name=txtEBVTxID >
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" <%If objRS4("TxID")=EBVTransplantID then Response.Write "Selected" %>>
							<%=objRS4("TxDate")%>
							 </option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing
							objRS1.Close
							Set objRS1 = Nothing%>
							</select>
							</td>

							</tr>
					<tr>
							<td colspan="2"> Recipient of High Risk Donor

							<%
							Dim HighRiskDonorViral
							Dim TransplantID

							Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select* from IDReviewHighRiskDonors where PatientID = " & Request.QueryString("ID")&" and Removed = '0' ", conn_max, 1, 3

							if objRS1.EOF then
							HighRiskDonorViral = "No"
							TransplantID= 0
							Else
							HighRiskDonorViral="Yes"
							TransplantID= objRS1("TxID")
							End If
							%>

							<input type=radio name=txtHighRiskDonorViral value=Yes <% If HighRiskDonorViral="Yes" Then Response.Write "CHECKED"%> >Yes
							<input type=radio name=txtHighRiskDonorViral value=No <% If HighRiskDonorViral="No" Then Response.Write "CHECKED"%> >No
							for Transplant:
							<%Set objRS4 =  Server.CreateObject("ADODB.Recordset")
							objRS4.Open "Select TxDate, TxID  from HeartTransplants where PatientID=" &Request.QueryString("ID")&" ORDER BY TxDate", conn_max, 1, 3
								%>
							<select name=txtTxID >
							<option></option>
							<%
							'Loop through the recordset adding each tx date to the combo box
							Do While Not objRS4.EOF%>
							<option value="<%=objRS4("TxID")%>" <%If objRS4("TxID")=TransplantID then Response.Write "Selected" %>>
							<%=objRS4("TxDate")%>
							 </option>
							<%
							objRS4.MoveNext
							Loop

							'Close and dereference database objects
							objRS4.Close
							Set objRS4 = Nothing

                            objRS1.Close
							Set objRS1 = Nothing
							%>
							</select>
							</td>
					</tr>
					</table>
							<hr>
							<table border=1 cellpadding=2 cellspacing=0 style="font:10pt Arial">
								<tr>
									<td colspan="3" align=center><font face="Arial Black">Serology</td>
									<td align=center><font face="Arial Black">Lab Date</td>
									<td align=center><font face="Arial Black">Result</td>
								</tr>
								<tr valign=top>
									<td nowrap><b>COVID-19</td>
									<td bgcolor="#dbdbdb" nowrap>Antibody, IgG</td>
									<td>
										<Select name=txtCOVIDAb ID="Select18">
											<Option <% If objRS("COVIDAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("COVIDAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("COVIDAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("COVIDAb")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("NCVIGR","237")%></td>
								</tr>
								<tr valign=top>
									<td nowrap><b>TB Test</td>
									<td bgcolor="#dbdbdb" nowrap>Quantiferon</td>
									<td>
										<Select name=txtQuantiferon ID="Select29">
											<Option <% If objRS("Quantiferon")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Quantiferon")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Quantiferon")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("Quantiferon")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("QFINT,QFTINT","201")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=2><b>HIV</td>
									<td bgcolor="#dbdbdb" nowrap>HIV1&2 EIA</td>
									<td>
										<Select name=txtHIVScreening ID="Select3">
											<Option <% If objRS("HIVScreening")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HIVScreening")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HIVScreening")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HIVScreening")="UNK/Cannot Disclose" or objRS("HIVScreening")="Not Done" or objRS("HIVScreening")="Pending" or objRS("HIVScreening")="Unknown" or objRS("HIVScreening")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("H12ER,HAGAB","65")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Western Blot</td>
									<td>
										<Select name=txtHIVWBlot ID="Select2">
											<Option <% If objRS("HIVWBlot")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HIVWBlot")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HIVWBlot")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HIVWBlot")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("H1WR","0")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=3><b>CMV</td>
									<td  bgcolor="#dbdbdb" nowrap>Antibody</td>
									<td>
										<Select name=txtCMVAb ID="Select4">
											<Option <% If objRS("CMVAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CMVAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CMVAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("CMVAb")="UNK/Cannot Disclose" or objRS("CMVAb")="Pending" or objRS("CMVAb")="Not Done" or objRS("CMVAb")="Unknown" or objRS("CMVAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("CMVRES","59")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>IgG</td>
									<td>
										<Select name=txtCMVIgG ID="Select5">
											<Option <% If objRS("CMVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CMVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CMVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("CMVIgG")="UNK/Cannot Disclose" or objRS("CMVIgG")="Pending" or objRS("CMVIgG")="Not Done" or objRS("CMVIgG")="Unknown" or objRS("CMVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("CMVGR","164")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>IgM</td>
									<td>
										<Select name=txtCMVIgM ID="Select6">
											<Option <% If objRS("CMVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CMVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CMVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("CMVIgM")="UNK/Cannot Disclose" or objRS("CMVIgM")="Pending" or objRS("CMVIgM")="Not Done" or objRS("CMVIgM")="Unknown" or objRS("CMVIgM")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("CMVMR","163")%></td>
								</tr>
								<tr valign=top>
									<td nowrap><b>HAV</td>
									<td bgcolor="#dbdbdb" nowrap>Antibody</td>
									<td>
										<Select name=txtHAV ID="Select17">
											<Option <% If objRS("HAV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HAV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HAV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HAV")="UNK/Cannot Disclose" or objRS("HAV")="Pending" or objRS("HAV")="Not Done" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("HA,HAGAR","64")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=6><b>HBV</td>
									<td bgcolor="#dbdbdb" nowrap>Core Antibody</td>
									<td>
										<Select name=txtHBcAb ID="Select7">
											<Option <% If objRS("HBcAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBcAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBcAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HBcAb")="UNK/Cannot Disclose" or objRS("HBcAb")="Pending" or objRS("HBcAb")="Not Done" or objRS("HBcAb")="Unknown" or objRS("HBcAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("BCAB","62")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Surface Antigen</td>
									<td>
										<Select name=txtHBsAg ID="Select8">
											<Option <% If objRS("HBsAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBsAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBsAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HBsAg")="UNK/Cannot Disclose" or objRS("HBsAg")="Pending" or objRS("HBsAg")="Not Done" or objRS("HBsAg")="Unknown" or objRS("HBsAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("HBAG","60")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Surface Antibody</td>
									<td>
										<Select name=txtHBsAb ID="Select9">
											<Option <% If objRS("HBsAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBsAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBsAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS("HBsAb")="UNK/Cannot Disclose" or objRS("HBsAb")="Pending" or objRS("HBsAb")="Not Done" or objRS("HBsAb")="Unknown" or objRS("HBsAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("BSAB","61")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Antibody Titer</td>
									<td><input type=text name=txtHBaT maxlength=50 size=3 value="<%=objRS("HBaT")%>" style="font:10pt Arial"></td>
									<td nowrap><%=GetLab("IUAB","109")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>E Antigen</td>
									<td>
										<Select name=txtHBeAg ID="Select10">
											<Option <% If objRS("HBeAg")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HBeAg")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HBeAg")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HBeAg")="UNK/Cannot Disclose" or objRS("HBeAg")="Pending" or objRS("HBeAg")="Not Done" or objRS("HBeAg")="Unknown" or objRS("HBeAg")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("HEAG","112")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>PCR Quant</td>
									<td><input type=text name=txtHBPCR maxlength=50 size=3 value="<%=objRS("HBPCR")%>" style="font:10pt Arial"></td>
									<td nowrap><%=GetLab("HBVPQR,HBVQR","113")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=2><b>HCV</td>
									<td bgcolor="#dbdbdb" nowrap>Antibody</td>
									<td>
										<Select name=txtHCAb ID="Select12">
											<Option <% If objRS("HCAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HCAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HCAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HCAb")="UNK/Cannot Disclose" or objRS("HCAb")="Not Done" or objRS("HCAb")="Pending"  or objRS("HCAb")="Unknown" or objRS("HCAb")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("HCABR,HCABRX","63")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>HCV RNA</td>
									<td>
										<Select name=txtHCVRNA ID="Select13">
											<Option <% If objRS("HCVRNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HCVRNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HCVRNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HCVRNA")="UNK/Cannot Disclose" or objRS("HCVRNA")="Not Done" or objRS("HCVRNA")="Pending" or objRS("HCVRNA")="Unknown" or objRS("HCVRNA")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("HCQNR","148")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=3><b>EBV</td>
									<td bgcolor="#dbdbdb" nowrap>IgG</td>
									<td>
										<Select name=txtEBVIgG ID="Select15">
											<Option <% If objRS("EBVIgG")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("EBVIgG")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("EBVIgG")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS("EBVIgG")="UNK/Cannot Disclose" or objRS("EBVIgG")="Pending" or objRS("EBVIgG")="Not Done" or objRS("EBVIgG")="Unknown" or objRS("EBVIgG")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("EBVIGG","71")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>IgM</td>
									<td>
										<Select name=txtEBVIgM ID="Select16">
											<Option <% If objRS("EBVIgM")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("EBVIgM")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("EBVIgM")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS("EBVIgM")="UNK/Cannot Disclose" or objRS("EBVIgM")="Pending" or objRS("EBVIgM")="Not Done" or objRS("EBVIgM")="Cannot Disclose" or objRS("EBVIgM")="Unknown" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("EBVIGM","72")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Nuclear Antibody</td>
									<td>
										<Select name=txtEBVNA ID="Select1">
											<Option <% If objRS("EBVNA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("EBVNA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("EBVNA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose"  <% If objRS("EBVNA")="UNK/Cannot Disclose" then response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("EBVNA","73")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=2><b>HSV</td>
									<td bgcolor="#dbdbdb" nowrap>Type I</td>
									<td>
										<Select name=txtHSV1 ID="Select19">
											<Option <% If objRS("HSV1")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HSV1")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HSV1")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HSV1")="UNK/Cannot Disclose" or objRS("HSV1")="Pending" or objRS("HSV1")="Not Done" or objRS("HSV1")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										    <Option value="Indeterminate" <% If objRS("HSV1")="Indeterminate" Then Response.Write "Selected"%>>IND
										</Select>
									</td>
									<td nowrap><%=GetLab("HSWBR,HSWRS1","69")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Type II</td>
									<td>
										<Select name=txtHSV2 ID="Select19">
											<Option <% If objRS("HSV2")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HSV2")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HSV2")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HSV2")="UNK/Cannot Disclose" or objRS("HSV2")="Pending" or objRS("HSV2")="Not Done" or objRS("HSV2")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										    <Option value="Indeterminate" <% If objRS("HSV2")="Indeterminate" Then Response.Write "Selected"%>>IND
										</Select>
									</td>
									<td nowrap><%=GetLab("HSWBR,HSWRS2","222")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=2><b>Syphilis</td>
									<td bgcolor="#dbdbdb" nowrap>RPR</td>
									<td>
										<Select name=txtRPR ID="Select20">
											<Option <% If objRS("RPR")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("RPR")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("RPR")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("RPR")="UNK/Cannot Disclose" or objRS("RPR")="Unknown" or objRS("RPR")="Pending" or objRS("RPR")="Indeterminate" or objRS("RPR")="Not Done" or objRS("RPR")="Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("RPR,RPRSCB","194")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Antibody EIA</td>
									<td>
										<Select name=txtSyphEIA ID="Select14">
											<Option <% If objRS("SyphEIA")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("SyphEIA")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("SyphEIA")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("SyphEIA")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("SYPHGI,SYPHT","195")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=2><b>Varicella</td>
									<td bgcolor="#dbdbdb" nowrap>VZ AB</td>
									<td>
										<Select name=txtVZV ID="Select21">
											<Option <% If objRS("VZV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("VZV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("VZV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("VZV")="UNK/Cannot Disclose" or objRS("VZV")="Unknown" or objRS("VZV")="Pending" or objRS("VZV")="Indeterminate" or objRS("VZV")="Not Done" or objRS("VZV")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("VZS","70")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Screen Interp</td>
									<td>
									</td>
									<td nowrap><%=GetLab("IN15","0")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=3><b>MMR</td>
									<td bgcolor="#dbdbdb" nowrap>Mumps</td>
									<td>
										<Select name=txtMumps ID="Select23">
											<Option <% If objRS("Mumps")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Mumps")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Mumps")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("Mumps")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("MPISR","200")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Rubeola (Measles)</td>
									<td>
										<Select name=txtRubeola ID="Select22">
											<Option <% If objRS("Rubeola")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Rubeola")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Rubeola")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("Rubeola")="UNK/Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("RBISR","199")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Rubella (German Measles)</td>
									<td>
										<Select name=txtRubella ID="Select24">
											<Option <% If objRS("Rubella")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Rubella")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Rubella")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("Rubella")="UNK/Cannot Disclose" or objRS("Rubella")="Unknown" or objRS("Rubella")="Pending" or objRS("Rubella")="Indeterminate" or objRS("Rubella")="Not Done" or objRS("Rubella")="Cannot Disclose" Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("RUAS","68")%></td>
								</tr>
								<tr valign=top>
									<td nowrap><b>Toxoplasma</td>
									<td bgcolor="#dbdbdb" nowrap>IgG</td>
									<td>
										<Select name=txtToxoplasma ID="Select25">
											<Option <% If objRS("Toxoplasma")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("Toxoplasma")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("Toxoplasma")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("Toxoplasma")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("TXGE,TOXOGI,TXIS","66")%></td>
								</tr>
								<tr valign=top>
									<td nowrap><b>HTLV</td>
									<td bgcolor="#dbdbdb" nowrap>Western Blot</td>
									<td>
										<Select name=txtHTLV ID="Select26">
											<Option <% If objRS("HTLV")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("HTLV")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("HTLV")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("HTLV")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("RHTLVC","0")%></td>
								</tr>
								<tr valign=top>
									<td nowrap><b>Strongyloides</td>
									<td bgcolor="#dbdbdb" nowrap>Antibody</td>
									<td>
										<Select name=txtStrongylAb ID="Select28">
											<Option <% If objRS("StrongylAb")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("StrongylAb")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("StrongylAb")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("StrongylAb")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("RSTR2G","0")%></td>
								</tr>
								<tr valign=top>
									<td nowrap rowspan=2><b>Coccidioides</td>
									<td bgcolor="#dbdbdb" nowrap>Ab by CF</td>
									<td><input type=text name=txtCoccidiCF maxlength=50 size=3 value="<%=objRS("CoccidiCF")%>" style="font:10pt Arial"></td>
									<td nowrap><%=GetLab("RCOCCF","0")%></td>
								</tr>
								<tr valign=top>
									<td bgcolor="#dbdbdb" nowrap>Ab by ID</td>
									<td>
										<Select name=txtCoccidiID ID="Select33">
											<Option <% If objRS("CoccidiID")="" Then Response.Write "Selected"%>>
											<Option value="Positive" <% If objRS("CoccidiID")="Positive" Then Response.Write "Selected"%>>POS
											<Option value="Negative" <% If objRS("CoccidiID")="Negative" Then Response.Write "Selected"%>>NEG
											<Option value="UNK/Cannot Disclose" <% If objRS("CoccidiID")="UNK/Cannot Disclose"  Then Response.Write "Selected"%>>UNK
										</Select>
									</td>
									<td nowrap><%=GetLab("RCOCID","0")%></td>
								</tr>
							</table><p/>
					<Table border=0 cellpadding="0" cellspacing="1" width="100%" ID="Table3">
						<tr><td colspan="3"><font face="Arial Black">Vaccinations</td>
							<td ><i>Dose 1</i></td>
							<td ><i>Dose 2</i></td>
							<td ><i>Dose 3</i></td>
							<td ><i>Dose 4</i></td>
						</tr>
						<tr>
							<td width="10%"></td>
							<td width="22%" bgcolor="#dbdbdb">Hepatitis A:</td>
							<td width="23%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %> ><input type=radio name=txtVaccHepA value="Yes" <% If objRS("VaccHepA")="Yes" Then Response.Write "CHECKED"%> ID="Radio16">Yes
								<input type=radio name=txtVaccHepA value="No" <% If objRS("VaccHepA")="No" Then Response.Write "CHECKED"%> ID="Radio17">No</td>
							<td  width="15%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepADose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHepADose1")%>" ID="Text8"></td>
							<td  width="15%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepADose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHepADose2")%>" ID="Text10"></td>
							<td  width="15%" <%if objRS("HAV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepADose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccHepADose3")%>" ID="Text22"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Hepatitis B:</td>
							<td <%if objRS("HBcAb")="Positive" or objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=radio name=txtVaccHepB value="Yes" <% If objRS("VaccHepB")="Yes" Then Response.Write "CHECKED"%> ID="Radio19">Yes
								<input type=radio name=txtVaccHepB value="No" <% If objRS("VaccHepB")="No" Then Response.Write "CHECKED"%> ID="Radio20">No</td>
							<td <%if objRS("HBcAb")="Positive" or objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHepBDose1")%>" ID="Text11"></td>
							<td <%if objRS("HBcAb")="Positive" or objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHepBDose2")%>" ID="Text12"></td>
							<td <%if objRS("HBcAb")="Positive" or objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccHepBDose3")%>" ID="Text14"></td>
							<td <%if objRS("HBcAb")="Positive" or objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBDose4 maxlength=10 onBlur="validate_date(this,'Dose 4 Date')" size=9 value="<%=objRS("VaccHepBDose4")%>" ID="Text7"></td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan=2>Twinrix:</td>
							<td><input type=text name=txtVaccTwinrixDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccTwinrixDose1")%>" ID="Text11"></td>
							<td><input type=text name=txtVaccTwinrixDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccTwinrixDose2")%>" ID="Text12"></td>
							<td><input type=text name=txtVaccTwinrixDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccTwinrixDose3")%>" ID="Text14"></td>
							<td><input type=text name=txtVaccTwinrixDose4 maxlength=10 onBlur="validate_date(this,'Dose 4 Date')" size=9 value="<%=objRS("VaccTwinrixDose4")%>" ID="Text13"></td>
						</tr>
						<tr>
							<td></td>
							<td bgcolor="#dbdbdb" colspan=2 align=right>Comment:</td>
							<td colspan= "3" <%if objRS("HBcAb")="Positive" or objRS("HBsAg")="Positive" or objRS("HBsAb")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccHepBComment  size=40 value="<%=objRS("VaccHepBComment")%>" ID="Text3"></td>
							</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Human Papillomavirus:</td>
							<td ><input type=radio name=txtVaccHPapillom value="Yes" <% If objRS("VaccHPapillom")="Yes" Then Response.Write "CHECKED"%> ID="Radio37">Yes
								<input type=radio name=txtVaccHPapillom value="No" <% If objRS("VaccHPapillom")="No" Then Response.Write "CHECKED"%> ID="Radio38">No</td>
							<td ><input type=text name=txtVaccHPapillomDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccHPapillomDose1")%>" ID="Text9"></td>
							<td ><input type=text name=txtVaccHPapillomDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccHPapillomDose2")%>" ID="Text16"></td>
							<td ><input type=text name=txtVaccHPapillomDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccHPapillomDose3")%>" ID="Text17"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Influenza:</td>
							<td ><input type=radio name=txtVaccFlu value="Yes" <% If objRS("VaccFlu")="Yes" Then Response.Write "CHECKED"%> ID="Radio22">Yes
								<input type=radio name=txtVaccFlu value="No" <% If objRS("VaccFlu")="No" Then Response.Write "CHECKED"%> ID="Radio23">No</td>
							<td ><input type=text name=txtVaccFluDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccFluDose1")%>" ID="Text15"></td>
							<td ><input type=text name=txtVaccFluDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccFluDose2")%>" ID="Text18"></td>
							<td ><input type=text name=txtVaccFluDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccFluDose3")%>" ID="Text36"></td>
							<td ><input type=text name=txtVaccFluDose4 maxlength=10 onBlur="validate_date(this,'Dose 4 Date')" size=9 value="<%=objRS("VaccFluDose4")%>" ID="Text37"></td>

						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">MMR:</td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=radio name=txtVaccMumps value="Yes" <% If objRS("VaccMumps")="Yes" Then Response.Write "CHECKED"%> ID="Radio31">Yes
								<input type=radio name=txtVaccMumps value="No" <% If objRS("VaccMumps")="No" Then Response.Write "CHECKED"%> ID="Radio32">No</td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccMumpsDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccMumpsDose1")%>" ID="Text24"></td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccMumpsDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccMumpsDose2")%>" ID="Text25"></td>
							<td <%if objRS("Mumps")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccMumpsDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccMumpsDose3")%>" ID="Text33"></td>

						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Meningococcus:</td>
							<td ><input type=radio name=txtVaccMeningo value="Yes" <% If objRS("VaccMeningo")="Yes" Then Response.Write "CHECKED"%> ID="Radio40">Yes
								<input type=radio name=txtVaccMeningo value="No" <% If objRS("VaccMeningo")="No" Then Response.Write "CHECKED"%> ID="Radio41">No</td>
							<td ><input type=text name=txtVaccMeningoDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccMeningoDose1")%>" ID="Text19"></td>
							<td ><input type=text name=txtVaccMeningoDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccMeningoDose2")%>" ID="Text20"></td>
							<td ><input type=text name=txtVaccMeningoDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccMeningoDose3")%>" ID="Text23"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Pneumovax: </td>
							<td ><input type=radio name=txtVaccPneumovax value="Yes" <% If objRS("VaccPneumovax")="Yes" Then Response.Write "CHECKED"%> ID="Radio43">Yes
								<input type=radio name=txtVaccPneumovax value="No" <% If objRS("VaccPneumovax")="No" Then Response.Write "CHECKED"%> ID="Radio44">No</td>
							<td ><input type=text name=txtVaccPneumovaxDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccPneumovaxDose1")%>" ID="Text26"></td>
							<td ><input type=text name=txtVaccPneumovaxDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccPneumovaxDose2")%>" ID="Text29"></td>
							<td ><input type=text name=txtVaccPneumovaxDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccPneumovaxDose3")%>" ID="Text21"></td>

						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Prevnar-13: </td>
							<td ><input type=radio name=txtVaccPrevnar value="Yes" <% If objRS("VaccPrevnar")="Yes" Then Response.Write "CHECKED"%> ID="Radio3">Yes
								<input type=radio name=txtVaccPrevnar value="No" <% If objRS("VaccPrevnar")="No" Then Response.Write "CHECKED"%> ID="Radio6">No</td>
							<td ><input type=text name=txtVaccPrevnarDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccPrevnarDose1")%>" ID="Text44"></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Tdap:</td>
							<td ><input type=radio name=txtVaccTetDiph value="Yes" <% If objRS("VaccTetDiph")="Yes" Then Response.Write "CHECKED"%> ID="Radio46">Yes
								<input type=radio name=txtVaccTetDiph value="No" <% If objRS("VaccTetDiph")="No" Then Response.Write "CHECKED"%> ID="Radio47">No</td>
							<td ><input type=text name=txtVaccTetDiphDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccTetDiphDose1")%>" ID="Text30"></td>
							<td ><input type=text name=txtVaccTetDiphDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccTetDiphDose2")%>" ID="Text31"></td>
							<td ><input type=text name=txtVaccTetDiphDose3 maxlength=10 onBlur="validate_date(this,'Dose 3 Date')" size=9 value="<%=objRS("VaccTetDiphDose3")%>" ID="Text32"></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Varicella:</td>
							<td <%if objRS("VZV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=radio name=txtVaccVaricella value="Yes" <% If objRS("VaccVaricella")="Yes" Then Response.Write "CHECKED"%> ID="Radio55">Yes
								<input type=radio name=txtVaccVaricella value="No" <% If objRS("VaccVaricella")="No" Then Response.Write "CHECKED"%> ID="Radio56">No</td>
							<td <%if objRS("VZV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccVaricellaDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccVaricellaDose1")%>" ID="Text39"></td>
							<td <%if objRS("VZV")="Positive" then response.Write "bgcolor=#dbdbdb" %>><input type=text name=txtVaccVaricellaDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccVaricellaDose2")%>" ID="Text40"></td>
							<td>&nbsp</td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Zoster:</td>
							<td ><input type=radio name=txtVaccZoster value="Yes" <% If objRS("VaccZoster")="Yes" Then Response.Write "CHECKED"%> ID="Radio58">Yes
								<input type=radio name=txtVaccZoster value="No" <% If objRS("VaccZoster")="No" Then Response.Write "CHECKED"%> ID="Radio59">No</td>
							<td ><input type=text name=txtVaccZosterDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccZosterDose1")%>" ID="Text41"></td>
							<td ></td>
							<td ></td>
						</tr>
						<tr></tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Shingrix:</td>
							<td ><input type=radio name=txtVaccShingrix value="Yes" <% If objRS("VaccShingrix")="Yes" Then Response.Write "CHECKED"%> ID="Radio1">Yes
								<input type=radio name=txtVaccShingrix value="No" <% If objRS("VaccShingrix")="No" Then Response.Write "CHECKED"%> ID="Radio45">No</td>
							<td ><input type=text name=txtVaccShingrixDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccShingrixDose1")%>" ID="Text27"></td>
							<td ><input type=text name=txtVaccShingrixDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccShingrixDose2")%>" ID="Text28"></td>
							<td ></td>
						</tr>
						<tr>
							<td ></td>
							<td bgcolor="#dbdbdb">Other:<input type=text name=txtVaccOtherName maxlength=50 size=11 value="<%=objRS("VaccOtherName")%>" ></td>
							<td ><input type=radio name=txtVaccOther value="Yes" <% If objRS("VaccOther")="Yes" Then Response.Write "CHECKED"%> ID="Radio9">Yes
								<input type=radio name=txtVaccOther value="No" <% If objRS("VaccOther")="No" Then Response.Write "CHECKED"%> ID="Radio25">No</td>
							<td ><input type=text name=txtVaccOtherDose1 maxlength=10 onBlur="validate_date(this,'Dose 1 Date')" size=9 value="<%=objRS("VaccOtherDose1")%>" ID="Text4"></td>
							<td ><input type=text name=txtVaccOtherDose2 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccOtherDose2")%>" ID="Text5"></td>
							<td ><input type=text name=txtVaccOtherDose3 maxlength=10 onBlur="validate_date(this,'Dose 2 Date')" size=9 value="<%=objRS("VaccOtherDose3")%>" ID="Text6"></td>

						</tr>
					</table>
					<hr>
					<%If FullAccess Then%>
						<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr valign=top>
							<td><input type="submit" name=btnSubmit value="Save"> <input Type="reset" Value="Reset"></td>
                            <td><input type=button value="Patient Letter" onclick="window.open('PatientLetter.asp?ID=<%=Request.QueryString("ID")%>')"></td>
                            <td><input type=button value="Outside Immunization Fax" onclick="window.open('OutVaccinesFax.asp?ID=<%=Request.QueryString("ID")%>')"></td>
						</tr>
						</table>
						</form>
					<%End If

				Function GetLab(mcode,labnum)
					Dim mySql,resultu,resulth,resulte,labuDt,labhDt,labeDt
					labuDt = CDate("1/1/1900")
					labhDt = labuDt
					labeDt = labuDt

            		mySql = "SELECT DISTINCT b.collect_dttm,r.result,t.lab_result_txt" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r inner join lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND lower(t.lab_result_txt) not like '%cancel.%'" & _
            		",mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND b.result_status = 'F'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq" & _
            		" AND m.mcode in ('" & Replace(mcode,",","','") & "')" & _
            		" ORDER BY b.collect_dttm desc"
            		Set rs = conn_mind.Execute(mySql)
            		If Not rs.EOF Then
                		labuDt = CDate(rs("collect_dttm"))
                		If Len(rs("result")) > 0 Then
                			resultu = rs("result")
                		Else
                			resultu = rs("lab_result_txt")
                		End If
                	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = conn_mindh.Execute(mySql)
            		If Not rs.EOF Then
                		labhDt = CDate(rs("collect_dttm"))
                		If Len(rs("result")) > 0 Then
                			resulth = rs("result")
                		Else
                			resulth = rs("lab_result_txt")
                		End If
                	End If
            		rs.Close
					Set rs = Nothing
            		Set rs = conn_max.Execute("SELECT DISTINCT LabDate,LabValue" & _
            		" FROM LabValues" & _
            		" WHERE PatientID = " & PatientID & _
            		" AND LabNum = " & labnum & _
            		" AND Len(LabValue) > 0" & _
            		" ORDER BY LabDate desc")
            		If Not rs.EOF Then
                		labeDt = CDate(rs(0))
                		resulte = rs(1)
                	End If
            		rs.Close
					Set rs = Nothing

            		If labuDt > labhDt And labuDt > labeDt Then
            			GetLab = labuDt & "</td><td>" & resultu
            		ElseIf labhDt > labuDt And labhDt > labeDt Then
            			GetLab = labhDt & "</td><td>" & resulth
            		ElseIf Len(resulte) > 0 Then
            			GetLab = labeDt & "</td><td>" & resulte
            		Else
            			GetLab = "&nbsp</td><td>&nbsp"
            		End If
				End Function

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					conn_max.Close
					Set conn_max = Nothing
					%>
					</p>
					</td>
			</tr>
		</table>
	</body>
</html>