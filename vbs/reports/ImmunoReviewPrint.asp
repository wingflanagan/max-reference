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
					Dim objRS3
					Dim objRS4
					Dim objRS1bis
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objRSBiop
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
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
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim tatyana
					Dim conn_mind
					Dim MindRS
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim meld
					Dim objRSU
					Dim strSQL3
					Dim objRSIm



					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")




					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select TxID, TxDate, ReferralID, LiverType, KidneyType, PancreasType From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate Desc" , oConn, 1, 3
					If not objRS.EOF then
						Dim DateOfTx
						DateOfTx = objRS("TxDate")
					End If



					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")&" "&DateOfTx%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>

			<%
				Dim Diagnosis1
				Diagnosis1=" "
				Dim Diagnosis2
				Diagnosis2=" "
				Dim RecEBVIgG
				RecEBVIgG= " "
				Dim RecEBVIgM
				RecEBVIgM= " "
				Dim RecCMV
				RecCMV=" "
				Dim DonorCMV
				DonorCMV=" "
				Dim DonorHighRiskViral
				DonorHighRiskViral=" "
				Dim RecHIV
				RecHIV=" "
				Dim RecHBsag
				RecHBsag=" "
				Dim RecHBcab
				RecHBcab=" "
				Dim RecHCab
				RecHCab=" "

			If not objRS.EOF then
				Set objRS3 = Server.CreateObject("ADODB.Recordset")

					If Len(objRS("LiverType"))>0 then
						strSQL3 = "Select PrimDx, SecDx, PrimDxSpecify, SecDxSpecify from PreTxLClinical Where (ReferralID =" & objRS("ReferralID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						Diagnosis1=objRS3("PrimDx")&" "&objRS3("PrimDxSpecify")
						Diagnosis2=objRS3("SecDx")&" "&objRS3("SecDxSpecify")
						End If
					Else
						strSQL3 = "Select KPrimDx, PPrimDx, KPrimDxSpecify, PPrimDxSpecify from PreTxKPClinical Where (ReferralID =" & objRS("ReferralID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						Diagnosis1=objRS3("KPrimDx")&" "&objRS3("KPrimDxSpecify")
						Diagnosis2=objRS3("PPrimDx")&" "&objRS3("PPrimDxSpecify")
						End If
					End If

				objRS3.Close
				Set objRS3 = Nothing

				Set objRS3 = Server.CreateObject("ADODB.Recordset")


						strSQL3 = "Select CMVAb from PreTxClinical Where (ReferralID =" & objRS("ReferralID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						RecCMV=objRS3("CMVAb")

						End If


				objRS3.Close
				Set objRS3 = Nothing

				Set objRS3 = Server.CreateObject("ADODB.Recordset")

					If Len(objRS("LiverType"))>0 then
						strSQL3 = "Select LCMV from TxLClinical Where (TxID =" & objRS("TxID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						DonorCMV=objRS3("LCMV")
						End If
					ElseIf Len(objRS("KidneyType"))>0 then
						strSQL3 = "Select KCMV from TxKClinical Where (TxID =" & objRS("TxID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						DonorCMV=objRS3("KCMV")
						End If
					Else
						strSQL3 = "Select PCMV from TxPClinical Where (TxID =" & objRS("TxID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						DonorCMV=objRS3("PCMV")
						End If
					End If

				objRS3.Close
				Set objRS3 = Nothing
				Set objRS3 = Server.CreateObject("ADODB.Recordset")

					If Len(objRS("LiverType"))>0 then
						strSQL3 = "Select LHighRiskDonorViral from TxLClinical Where (TxID =" & objRS("TxID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						DonorHighRiskViral=objRS3("LHighRiskDonorViral")
						End If
					ElseIf Len(objRS("KidneyType"))>0 then
						strSQL3 = "Select KHighRiskDonorViral from TxKClinical Where (TxID =" & objRS("TxID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						DonorHighRiskViral=objRS3("KHighRiskDonorViral")
						End If
					Else
						strSQL3 = "Select PHighRiskDonorViral from TxPClinical Where (TxID =" & objRS("TxID")&")"
						objRS3.Open strSQL3, Oconn, 1, 3
						If not objRS3.EOF then
						DonorHighRiskViral=objRS3("PHighRiskDonorViral")
						End If
					End If

				objRS3.Close
				Set objRS3 = Nothing

			End if

			objRS.Close
				Set objRS = Nothing

			Set objRS = Server.CreateObject("ADODB.Recordset")
			objRS.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Treatment='Rejection' or Type in ('Kidney Rejection acute','Liver Rejection acute','Liver Rejection chronic','Kidney Rejection chronic','Kidney Rejection antibody mediated','Kidney Rejection hyperacute','Pancreas Rejection acute','Pancreas Rejection chronic')) order by EventDate Desc" , oConn, 1, 3
			Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From Protocols Where PatientID="&Request.QueryString("ID")&" order by StartDate Desc" , oConn, 1, 3
							%>

		<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">

					<tr> <td colspan="2"><p>Diagnosis: <font color="Red"><%=Diagnosis1&" "&Diagnosis2%></font></p></td>
					</tr>
					<tr> <td colspan="2"><p>CMV Status: <font color="Orange"><b><%If Len(RecCMV)>0 then response.Write"Recipient "&RecCMV %><%If Len(DonorCMV)>0 then response.Write", Donor "&DonorCMV%></font></b></td>
					</tr>
					<tr> <td colspan="2"><p>EBV Status: <font color="Orange"><b><%If len(RecEBVIgG)>0 then response.Write"IgG "&RecEBVIgG%> <%If len(RecEBVIgM)>0 then response.Write", IgM "&RecEBVIgM%></font></b></td>
					</tr>
					<tr> <td ><p>HIV Status: <font color="Orange"><b><%=RecHIV%></font></b></td>
					<td><font color="Orange" size=+1><b><%If objRS2("ImmunoWeekCMV") then response.Write" NEEDS WEEKLY CMV" %></font></td>
					</tr>
					<tr> <td colspan="2"><p>HepB Status: <font color="Orange"><b><%If len(RecHBsag)>0 then response.Write"HBsag "&RecHBsag%> <%If len(RecHBcab)>0 then response.Write", HBcab "&RecHBcab%></font></b></td>
					</tr>
					<tr> <td colspan="2"><p>HepC Status: <font color="Orange"><b><%If len(RecHCab)>0 then response.Write"HCab "&RecHCab%></font></b></td>
					</tr>
					<tr> <td colspan="2"><p>High Risk Donor for Viral Disease Status: <font color="Orange"><b><%=DonorHighRiskViral%></font></b></td>
					</tr>
					<tr> <td colspan="2"><p>Last Event of Rejection: <%If not objRS.EOF then response.write objRS("Type") &" on "& objRS("EventDate")%></font></p></td>
					</tr>
					<tr> <td colspan="2"><p>Protocols:
					<%If not objRS1.EOF then
						Do while not objRS1.EOF%>
						<font color="green"><br><%=objRS1("StartDate")&" - "&objRS1("StopDate")&" "&objRS1("Purpose")&" "&objRS1("Type")%></font>
						<%objRS1.MoveNext
						 Loop

					 End If%>
					 </td>
					</tr>
					<tr> <td colspan="2"><p>Comment: <font color="Blue"><%=objRS2("ImmunoComment")%></font></p></td>
					</tr>
					<tr> <td colspan="2"><p>Immuno Goals: <font color="Blue"><%=objRS2("ImmunoGoal")%></font></p></td>
					</tr>

			</table>

		<hr color="#191995">


		<%objRS.Close
	Set objRS = Nothing
	objRS1.Close
	Set objRS1 = Nothing


	'to determine the greater lab date within the Mind table and the LabValue table


		Dim MindRS1
		Dim maxdate
		Set MindRS1 = conn_mind.Execute("SELECT max(vw_lab_batt_result_mcode.collect_dttm) as maxcollectdate FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','URIC','CA','P','MG','CHOL','TRIG','WBC','HCT','MCV','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','CLEAR','TP','RHAT','A1C','A1CRPD','LPASE','CPEP','HDL','LDL','SIROL','CSA','CSPR', 'FK506', 'TACRO','MPA', 'AFPNOT', 'CMVQNR', 'UBKQNR', 'BKVQNR', 'RLEFM','IMMFCN', 'TPPT','TNEUT','ATPLVL','IPTH', 'VITDT','RVITDO','CRETV','CREPT', 'CREPU','PCRAT','UMALSP', 'TPPU','LEFLUR','BILD','CAPT','FER','LD','TRSATD','HPT') and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(MindRS1("maxcollectdate") ) then
			If MindRS1("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = MindRS1("maxcollectdate")
			Else
			maxdate = objRS4("maxlabdate")
			End IF
		elseif ISNULL(objRS4("maxlabdate")) then
		maxdate =MindRS1("maxcollectdate")
		Elseif ISNULL(MindRS1("maxcollectdate") ) then
		maxdate = objRS4("maxlabdate")
		End If
		objRS4.close
		Set objRS4 = Nothing
		MindRS1.close
		Set MindRS1 = Nothing

					Set objRS1 = Server.CreateObject("ADODB.Recordset")
						set objRS = Server.CreateObject("ADODB.Recordset")
						set objRSBiop = Server.CreateObject("ADODB.Recordset")
				If Len(Request.Form("txtStartDate"))>0 and Len(Request.Form("txtEndDate"))>0 then

						objRSBiop.Open "Select * From Biopsy Where PatientID="&Request.QueryString("ID")&" and (BiopsyDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"') order by BiopsyDate Asc" , oConn, 1, 3
						objRS.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and  (LabDate between '"&Request.Form("txtStartDate")&"' and '"&Request.Form("txtEndDate")&"' )  order by LabDate Asc, LabNum Asc" , oConn, 1, 3
						Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result,abn_flag, result_status, collect_dttm FROM vw_lab_batt_result_mcode WHERE (collect_dttm between date('"&Request.Form("txtStartDate")&"') and date('"&Request.Form("txtEndDate")&"') )  and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
						Set MindRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode IN ('IUAB','HBVQNR','HCQNR','HBVPQR','HBAG','HEAB', 'HEAG','UBKQNR','BKVQNR','CSA','CMVQNR','FK506','TACRO','IMMFCN','ATPLVL','SIROL','MPA','RLEFM','LEFLUR','BILD','AFPNOT') AND (collect_dttm between date('"&Request.Form("txtStartDate")&"') and date('"&Request.Form("txtEndDate")&"') ) and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")


				Else
						objRSBiop.Open "Select * From Biopsy Where PatientID="&Request.QueryString("ID")&" and (BiopsyDate between DateAdd(day,-(15+30*"&Request.Form("monthsback")&"),'"&maxdate&"') and '"&maxdate&"') order by BiopsyDate Asc" , oConn, 1, 3
						objRS.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and (LabDate between DateAdd(day,-(15+30*"&Request.Form("monthsback")&"),'"&maxdate&"') and '"&maxdate&"')  order by LabDate Asc, LabNum Asc" , oConn, 1, 3
						Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result, collect_dttm FROM vw_lab_batt_result_mcode WHERE (collect_dttm between date('"&maxdate&"')+date('1 days')-date('15 days')-date('"&Request.Form("monthsback")&" months') and date('"&maxdate&"')+date('1 days') ) and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
						Set MindRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode IN ('IUAB','HBVQNR','HCQNR','HBVPQR','HBAG','HEAB', 'HEAG','UBKQNR','BKVQNR','CSA','CMVQNR','FK506','TACRO', 'IMMFCN','ATPLVL','SIROL','MPA','RLEFM','LEFLUR','BILD','AFPNOT') AND (collect_dttm between date('"&maxdate&"')+date('1 days')-date('15 days')-date('"&Request.Form("monthsback")&" months') and date('"&maxdate&"')+date('1 days') ) and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")

				End If

				adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adinteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Open the recordset
					objRS1.Open

					'Loop through the recordset MindRS1 adding each record to the objRS1
					Do While Not MindRS1.EOF
					If Len(MindRS1("lab_result_txt"))>0 Then

						IF MindRS1("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 109
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HBVQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 110
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HCQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 148
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 113
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 60
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HEAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 111
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HEAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 112
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UBKQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 43
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="BKVQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 44
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="CSA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 38
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="CMVQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 42
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="TACRO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 39
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="FK506" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 39
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="IMMFCN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 46
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="ATPLVL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 46
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="SIROL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 37
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="MPA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 40
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="RLEFM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 45
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="LEFLUR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 45
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="BILD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 160
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="AFPNOT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 41
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
				End If
					MindRS1.MoveNext
					Loop

					'Loop through the recordset MindRS adding each record to the objRS1
					Do While Not MindRS.EOF
					If Len(MindRS("result")) >0 Then
						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 2
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 1
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 3
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 4
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GLU" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 5
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 6
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 7
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="AYT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 8
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="URIC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 9
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 10
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 11
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 12
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CHOL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 13
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRIG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 14
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="WBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 15
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 16
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MCV" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 17
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 18
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 19
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROINR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 20
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PTTPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 21
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BIL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 22
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="AST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 23
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 24
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALK" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 25
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GGT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 26
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 27
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CLEAR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 29
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 30
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RHAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 31
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="A1C" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 32
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="A1CRPD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 32
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="LPASE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 33
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CPEP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 34
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HDL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 35
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="LDL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 36
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="SIROL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 37
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 38
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSPR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 38
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TACRO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 39
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FK506" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 39
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MPA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 40
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="AFPNOT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 41
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CMVQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 42
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UBKQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 43
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BKVQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 44
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RLEFM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 45
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="LEFLUR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 45
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BILD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 160
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="IMMFCN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 46
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ATPLVL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 46
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TPPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 47
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TNEUT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 49
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="IPTH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 74
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))

							objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 75
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))

							objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 107
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CRETV" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 114
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CREPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 126
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CREPU" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 116
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PCRAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 147
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UMALSP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 167
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TPPU" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 117
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CAPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 123
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 54
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 53
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="LD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 137
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 138
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

					End If
					MindRS.MoveNext
					Loop

					'Loop through the recordset objRS adding each record to the objRS1
					Do While Not objRS.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 objRS1("LabValue") = objRS("LabValue")
						If objRS("LabNum")=1 then
						objRS1("LabNum") = 2
						ElseIf objRS("LabNum")=2 then
						objRS1("LabNum") = 1
						Else
						objRS1("LabNum") = objRS("LabNum")
						End If
						objRS1("LabDate") = objRS("LabDate")
        					objRS1.Update

					objRS.MoveNext
					Loop


					'Loop through the recordset objRSBiop adding each record to the objRS1
					Do While Not objRSbiop.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 objRS1("LabValue") = objRSBiop("Rejection")
						objRS1("LabNum") = 0
						objRS1("LabDate") = objRSBiop("BiopsyDate")
        					objRS1.Update

					objRSBiop.MoveNext
					Loop


					objRS1.Sort = "LabDate desc, LabNum Asc"


		%>

			<%If not objRS1.EOF  then
				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")%>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<%Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("LabDate")%></font></td>
								<%End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td colspan="2" align="left"><font face="Arial Black">Chemistry</font></td>
							<td></td>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Na</font></td>

							<%objRS1.MoveFirst

							jDate = 0
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if objRS1("LabNum")=1 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Else%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							objRS1.MoveNext
							Loop%>
						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">K+</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 2
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<2 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=2 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>2 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=2 and previousValue<>2 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>2 and previousValue<2 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>


						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cl</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 3
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<3 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=3 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>3 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=3 and previousValue<>3 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>3 and previousValue<3 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>


						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CO2</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 4
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<4 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=4 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>4 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=4 and previousValue<>4 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>4 and previousValue<4 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">GLU</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 5
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<5 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=5 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>5 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=5 and previousValue<>5 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>5 and previousValue<5 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">BUN</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 6
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<6 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=6 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>6 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=6 and previousValue<>6 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>6 and previousValue<6 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 7
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<7 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=7 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>7 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=7 and previousValue<>7 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>7 and previousValue<7 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">est GFR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 48
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<48 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=48 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>48 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=48 and previousValue<>48 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>48 and previousValue<48 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Amylase</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 8
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<8 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=8 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>8 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=8 and previousValue<>8 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>8 and previousValue<8 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Lipase</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 33
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<33 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=33 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>33 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=33 and previousValue<>33 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>33 and previousValue<33 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">UR. A.</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 9
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<9 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=9 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>9 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=9 and previousValue<>9 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>9 and previousValue<9 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ca</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 10
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<10 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=10 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>10 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=10 and previousValue<>10 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>10 and previousValue<10 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">P</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 11
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<11 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=11 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>11 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=11 and previousValue<>11 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>11 and previousValue<11 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Mg</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 12
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<12 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=12 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>12 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=12 and previousValue<>12 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>12 and previousValue<12 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CHOL</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 13
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<13 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=13 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>13 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=13 and previousValue<>13 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>13 and previousValue<13 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">TRIG</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 14
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<14 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=14 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>14 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=14 and previousValue<>14 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>14 and previousValue<14 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HDL</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 35
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<35 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=35 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>35 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=35 and previousValue<>35 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>35 and previousValue<35 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">LDL</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 36
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<36 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=36 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>36 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=36 and previousValue<>36 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>36 and previousValue<36 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>


						<tr>
							<td align="left"><font face="Arial Black">Hematology</font></td>


						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">WBC</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 15
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<15 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=15 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>15 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=15 and previousValue<>15 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>15 and previousValue<15 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hct</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 16
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<16 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=16 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>16 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=16 and previousValue<>16 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>16 and previousValue<16 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">MCV</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 17
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<17 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=17 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>17 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=17 and previousValue<>17 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>17 and previousValue<17 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Plt.</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 18
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<18 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=18 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>18 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=18 and previousValue<>18 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>18 and previousValue<18 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">ANC</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 49
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<49 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=49 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>49 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=49 and previousValue<>49 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>49 and previousValue<49 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>


						</tr>

						<tr>
							<td align="left"><font face="Arial Black">Coagulation</font></td>


						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PT</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 19
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<19 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=19 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>19 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=19 and previousValue<>19 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>19 and previousValue<19 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>


						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">INR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 20
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<20 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=20 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>20 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=20 and previousValue<>20 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>20 and previousValue<20 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>


						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PTT</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 21
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<21 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=21 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>21 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=21 and previousValue<>21 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>21 and previousValue<21 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="left"><font face="Arial Black">Liver Function</font></td>


						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">BILI</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 22
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<22 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=22 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>22 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=22 and previousValue<>22 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>22 and previousValue<22 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">DBILI</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 160
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<160 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=160 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>160 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=160 and previousValue<>160 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>160 and previousValue<160 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">AST</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 23
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<23 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=23 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>23 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=23 and previousValue<>23 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>23 and previousValue<23 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">ALT</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 24
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<24 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=24 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>24 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=24 and previousValue<>24 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>24 and previousValue<24 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">AP</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 25
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<25 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=25 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>25 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=25 and previousValue<>25 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>25 and previousValue<25 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">GGT</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 26
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<26 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=26 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>26 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=26 and previousValue<>26 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>26 and previousValue<26 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Serum Protein</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 30
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<30 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=30 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>30 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=30 and previousValue<>30 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>30 and previousValue<30 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">ALB</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 27
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<27 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=27 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>27 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=27 and previousValue<>27 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>27 and previousValue<27 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="left"><font face="Arial Black">24 Hour Urine</font></td>
						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Volume 24hr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 114
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<114 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=114 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>114 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=114 and previousValue<>114 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>114 and previousValue<114 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Creatinine 24hr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 126
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<126 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=126 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>126 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=126 and previousValue<>126 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>126 and previousValue<126 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CrCl 24hr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 29
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<29 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=29 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>29 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=29 and previousValue<>29 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>29 and previousValue<29 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Protein 24hr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 47
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<47 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=47 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>47 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=47 and previousValue<>47 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>47 and previousValue<47 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Calcium 24hr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 123
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<123 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=123 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>123 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=123 and previousValue<>123 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>123 and previousValue<123 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Spot U Cr(mg/dl)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 116
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<116 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=116 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>116 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=116 and previousValue<>116 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>116 and previousValue<116 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Spot U Protein(mg/dl)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 117
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<117 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=117 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>117 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=117 and previousValue<>117 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>117 and previousValue<117 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ur Pr/Cr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 147
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=147 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=147 and previousValue<>147 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>147 and previousValue<147 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
                        <tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ur Microalb/Pr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 167
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<167 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=167 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>167 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=167 and previousValue<>167 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>167 and previousValue<167 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="left"><font face="Arial Black">Other Labs</font></td>
						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HbA1C</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 32
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<32 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=32 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>32 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=32 and previousValue<>32 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>32 and previousValue<32 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">C-pep</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 34
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<34 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=34 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>34 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=34 and previousValue<>34 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>34 and previousValue<34 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>


						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">AFP</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 41
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<41 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=41 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>41 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=41 and previousValue<>41 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>41 and previousValue<41 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PTH</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 74
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<74 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=74 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>74 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=74 and previousValue<>74 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>74 and previousValue<74 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vit D (25 Hydroxy)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 75
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<75 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=75 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>75 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=75 and previousValue<>75 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>75 and previousValue<75 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vit D(Dihyd)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 107
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<107 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=107 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>107 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=107 and previousValue<>107 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>107 and previousValue<107 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ferritin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 54
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<54 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=54 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>54 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=54 and previousValue<>54 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>54 and previousValue<54 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Transferrin Sat</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 53
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<53 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=53 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>53 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=53 and previousValue<>53 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>53 and previousValue<53 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">LD</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 137
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<137 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=137 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>137 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=137 and previousValue<>137 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>137 and previousValue<137 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Haptoglobin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 138
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<138 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=138 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>138 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=138 and previousValue<>138 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>138 and previousValue<138 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CMV PCR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 42
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<42 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=42 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>42 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=42 and previousValue<>42 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>42 and previousValue<42 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PCR BK Urine</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 43
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<43 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=43 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>43 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=43 and previousValue<>43 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>43 and previousValue<43 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PCR BK Serum</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 44
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<44 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=44 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>44 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=44 and previousValue<>44 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>44 and previousValue<44 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="left"><font face="Arial Black">Biopsy</font></td>
						</tr>

						<tr>
							<td align="left" bgcolor="#dbdbdb"><font size="-2">Rejection</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 0
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<0 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=0 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>0 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=0 and previousValue<>0 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>0 and previousValue<0 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>


						<tr>
							<td align="left"><font face="Arial Black">Immuno.</font></td>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cylex</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 46
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<46 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=46 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>46 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=46 and previousValue<>46 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>46 and previousValue<46 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">SIROL dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Immuno='Sirolimus' and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>


						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">SIROL level</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 37
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<37 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=37 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>37 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=37 and previousValue<>37 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>37 and previousValue<37 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Sirol Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("SirolOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("SirolOrder")%></font></td>
									<%End If
								Else
								Response.write "<td> &nbsp; </td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
							<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">EVEROL dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Immuno='Everolimus' and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>


						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">EVEROL level</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 166
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<166 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=166 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>166 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=166 and previousValue<>166 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>166 and previousValue<166 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Everol Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("EverolOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("EverolOrder")%></font></td>
									<%End If
								Else
								Response.write "<td> &nbsp; </td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">CSA dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (Immuno='CSA' or Immuno='Neoral') and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>



						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CSA level</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 38
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<38 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=38 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>38 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=38 and previousValue<>38 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>38 and previousValue<38 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">CSA Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("CSAOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("CSAOrder")%></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Tacro dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Immuno='Tac' and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>



						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Tacro level</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 39
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<39 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=39 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>39 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=39 and previousValue<>39 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>39 and previousValue<39 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Tacro Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("TacroOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("TacroOrder")%></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-4">Antimetabolite dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antimetabolite' and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Immuno")&": "&objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>
								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>



						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb" ><font size="-2">MMF level</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 40
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<40 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=40 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>40 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=40 and previousValue<>40 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>40 and previousValue<40 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Leflunomide level</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 45
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<45 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=45 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>45 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=45 and previousValue<>45 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>45 and previousValue<45 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="CENTER"><font size="-3" face="Arial Black">Antimetabolite Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("MMFOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("MMFOrder")%></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Steroid dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Steroid' and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Immuno")&": "&objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>

								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>



						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Steroid Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("SteroidOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("SteroidOrder")%></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Antibody dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Antibody' and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Immuno")&": "&objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>

								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>



						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Antibody Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("AntibodyOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("AntibodyOrder")%></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Cytokine Inhib dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and Category='Cytokine Inhibitor' and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Immuno")&": "&objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>

								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>



						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Cytokine Inhib Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("CytokineInhibitorOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("CytokineInhibitorOrder")%></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="center" bgcolor="#dbdbdb"><font size="-2">Other dose</font></td>
							<%objRS1.MoveFirst
							iDate = 0
							jDate = objRS1("LabDate")
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSIm = Server.CreateObject("ADODB.Recordset")
								objRSIm.Open "Select * From Immunosup Where PatientID="&Request.QueryString("ID")&" and (Category='Other' or Immuno='Neoral' or Immuno='Sang Cy A')and StartDate<'"&FormatDateTime(jDate,2)&"' and (StopDate IS Null or StopDate>='"&FormatDateTime(jDate,2)&"') order by StartDate desc" , oConn, 1, 3%>

								<td align="center"><font size="-2"><%if not objRSIm.EOF then response.write objRSIm("Immuno")&": "&objRSIm("Dose")&" "&objRSIm("Frequency")%>&nbsp;</font></td>

								<%objRSIm.Close
								Set objRSIm = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>



						</tr>

						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Other Order</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									If Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td align="center"><font size="-2"><%=objRSU("OtherOrder")%>&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"><%=objRSU("OtherOrder")%></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb" align="CENTER"><font size="-2" face="Arial Black">Comments</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									if Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then%>
									<td bgcolor="#dbdbdb" align="center"><font size="-2"><%=objRSU("Comments")%>&nbsp;</font></td>
									<%Else%>
									<td bgcolor="#dbdbdb" align="center"><font size="-2"><%=objRSU("Comments")%></font></td>
									<%End If
								Else%>
								<td bgcolor="#dbdbdb"> &nbsp; </td>
								<%End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">MD Check</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>

								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									if Len(objRSU("MDReview"))>0 or objRSU("Removed")=True then
											If objRSU("NoChange")=True then %>
										<td align="center"><font size="-2">No Change</font></td>
											<%elseif objRSU("NoChange")=False then%>
							 			<td align="center"><font size="-2">Changes</font></td>
											<%Else%>
										<td align="center"><font size="-2">&nbsp;</font></td>
											<%End If%>
									<%Else%>
										<td align="center"><input type=radio name="txtNoChange<%=objRSU("ReviewID")%>"  value=1 ><font size="-2">No Change</font>
										<input type=radio name="txtNoChange<%=objRSU("ReviewID")%>"  value=0 ><font size="-2">Changes</font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>
								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Date Stamp</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>
							<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then%>
									<td align="center"><font size="-2"><%=objRSU("MDReview")&" "&objRSU("ReviewDate")%></font></td>

								<%Else
								Response.write "<td> &nbsp; </td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>


						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Patient Notified</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>
								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									if Len(objRSU("DatePtNotified"))>0 then%>
									<td align="center"><font size="-2"><%=objRSU("DatePtNotified")%><input type="hidden" name="txtDatePtNotified<%=objRSU("ReviewID")%>" value="<%=objRSU("DatePtNotified")%>">&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Pt Notified Stamp</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>
							<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then%>
									<td align="center"><font size="-2"><%=objRSU("PtNotifiedBy")%></font></td>

								<%Else
								Response.write "<td> &nbsp; </td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
							<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Addendum</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>
								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									if Len(objRSU("Addendum"))>0 then%>
									<td align="center"><font size="-2"><%=objRSU("Addendum")%><input type="hidden" name="txtAddendum<%=objRSU("ReviewID")%>" value="<%=objRSU("Addendum")%>">&nbsp;</font></td>
									<%Else%>
									<td align="center"><font size="-2"></font></td>
									<%End If
								Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>
						<tr>
							<td align="CENTER"><font size="-2" face="Arial Black">Addendum Stamp</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>
							<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then%>
									<td align="center"><font size="-2"><%=objRSU("AddendumBy")%></font></td>

								<%Else
								Response.write "<td> &nbsp; </td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

						 <tr>
							<td align="CENTER"><font size="-2" face="Arial Black">RN Note<br>Authentication</font></td>
							<%objRS1.MoveFirst
							jDate = objRS1("LabDate")
							iDate = 0
							Do While not objRS1.EOF%>
								<%If not iDate = jDate then
								Set objRSU = Server.CreateObject("ADODB.Recordset")
								objRSU.Open "Select * From ImmunoReview where LabDate='"&jDate&"' and PatientID="&Request.QueryString("ID")&"  " , oConn, 1, 3
								If not objRSU.EOF then
									if Len(objRSU("RNNoteAuthenticated"))>0 then%>
									<td align="center"><font size="-2"><%=objRSU("RNNote")%> by <%=objRSU("RNNoteAuthenticated")%><input type="hidden" name="txtRNNote<%=objRSU("ReviewID")%>" value="<%=objRSU("RNNote")%>">&nbsp;</font>
									<%Else%>
									<td align="center"><%=objRSU("RNNote")%></font>

					                 <%End If%>
					                </td>
								<%Else
								Response.write "<td>&nbsp;</td>"
								End If
								objRSU.Close
								Set objRSU = Nothing
								End If%>

								<%iDate = objRS1("LabDate")
							objRS1.MoveNext
								If not objRS1.EOF Then
								jDate = objRS1("LabDate")
								Else
								jDate = 0
								End If
							Loop%>
						</tr>

				</table>

				<br>

			<%End IF

					objRS.Close
					Set objRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing
					objRS1.Close
					Set objRS1 = Nothing
						objRS2.Close
						Set objRS2 = Nothing
						Set objParm2 = Nothing
						Set objCmd2 = Nothing
					oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing
					%>

					</p>

				</body>

</html>

