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
	<style>
	.break { page-break-before: always; }
	</style>
	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0">



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim jDate
					Dim objRS3
					Dim adVarChar
					Dim iDate
					Dim objCmd3
					Dim adDate
					Dim objCmd2
					Dim objCmd1
					Dim objRS4
					Dim objRS2
					Dim objRS5
					Dim patno
					Dim note
					Dim myMail
					Dim ProviderSection
					Dim objRS1
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim conn_mind
					Dim objParm
					Dim MaxRS
					Dim MindRS
					Dim MindRS1
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim objCmd
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim LinesCount
					Dim addBlank
					dim npi1
							npi1 = 0
							dim npi2
							npi2 = 0
							dim npi3
							npi3 = 0
							dim npi4
							npi4 = 0
							dim npi5
							npi5 = 0
					Dim missingNPI
					missingNPI=""

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Dim UserRS1
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1




		Set objRS1 =  Server.CreateObject("ADODB.Recordset")
		objRS1.Open "Select* from ImmunoReview where (ReviewID =" & Request.QueryString("ReviewID")&")", oConn, 1, 3


							Set objCmd1 = Server.CreateObject("ADODB.command")
							Set objParm1 = Server.CreateObject("ADODB.Parameter")
							Set objRS3 = Server.CreateObject("ADODB.recordset")

							Set objCmd1.ActiveConnection = oConn
							objCmd1.CommandText = "qProviders"
							objCmd1.CommandType = adCmdStoredProc

							objParm1.Name = "ID"
							objParm1.Type = adInteger
							objParm1.Direction = adParamInput
							objParm1.Value = objRS1("PatientID")

							objCmd1.Parameters.Append objParm1

							Set objRS3 = objCmd1.Execute


					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "qpagePatientInfo"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "ID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = objRS1("PatientID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute


				Set conn_mind = Server.CreateObject("ADODB.Connection")
						conn_mind.Open Session("conn_mind")
					   
						Set objRS2 = Server.CreateObject("ADODB.Recordset")
						set MaxRS = Server.CreateObject("ADODB.Recordset")
				

							MaxRS.Open "Select * From qLabValues Where PatientID="&objRS1("PatientID")&" and LabDate between '"&Date&"' and DateAdd(day,+1,'"&Date&"')  " , oConn, 1, 3
							Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result,result_status, abn_flag,  collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE (collect_dttm between '"&Date&"' and dateadd(d,1,'"&Date&"')) and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' ")
							Set MindRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE lab_result_txt.note_no=0 AND (lab_batt.collect_dttm  between '"&Date&"' and dateadd(d,1,'"&Date&"')) and vw_lab_result_mcode.pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' ")
					adVarChar = 200

					adDate = 7


					'Our LabValue or result field
        				objRS2.Fields.Append "LabValue", adVarChar, 2000

					'Our LabLabel field
        				objRS2.Fields.Append "LabLabel",adVarChar, 20

					'Our LabDate field
        				objRS2.Fields.Append "LabDate", adDate, 50

        				'Open the recordset
					objRS2.Open

					'Loop through the recordset MindRS1 adding each record to the objRS2
					Do While Not MindRS1.EOF
					If Len(MindRS1("lab_result_txt"))>0 and Left(MindRS1("lab_result_txt"),2)<>" [" Then

						IF MindRS1("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "HBsabTiter"
							objRS2("LabDate") = MindRS1("collect_dttm")

        						objRS2.Update
						End If
						IF MindRS1("code")="HBVQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "HBDNA"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="HCQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "HCVPCR"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "HBPCR"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If

						IF MindRS1("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "HBsAG"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="HEAB" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "HBeAb"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="BILD" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "DBILI"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="HEAG" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = HBeAg
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="UBKQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "BK PCR Urine"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="BKVQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "BK PCR Serum"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="CSA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "CSA"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="CMVQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "CMV PCR"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="TACRO" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "Tacro"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="FK506" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "Tacro"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="IMMFCN" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "Cylex"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="ATPLVL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "Cylex"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="SIROL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "SIROL"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="MPA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "MMF"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="RLEFM" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "Leflunomide"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS1("code")="LEFLUR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	objRS2("LabValue") = MindRS1("lab_result_txt")
							objRS2("LabLabel") = "Leflunomide"
							objRS2("LabDate") = MindRS1("collect_dttm")
        						objRS2.Update
						End If
				End If
					MindRS1.MoveNext
					Loop

					'Loop through the recordset MindRS adding each record to the objRS1
					Do While Not MindRS.EOF

					If Len(MindRS("result")) >0 or MindRS("result_status")="P" Then

						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "K"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update

						End If
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Na"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew


							If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "Cl"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew


							If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "CO2"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="GLU" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "GLU"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "BUN"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "CRE"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="AYT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "AMY"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="URIC" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "UR. A."
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Ca"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "P"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="MG" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Mg"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CHOL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "CHOL"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="TRIG" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew


							If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "TRIG"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="WBC" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "WBC"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Hct"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="MCV" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "MCV"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="PLT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Plt."
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="PROPAT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "PT"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="PROINR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "INR"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="PTTPAT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "PTT"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="BIL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Bili"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="BILD" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "DBILI"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="AST" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew


							If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "AST"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="ALT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "ALT"

							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="ALK" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "ALK"

							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="GGT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "GGT"

							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "ALB"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If

						IF MindRS("code")="CLEAR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Cr Clear"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="TP" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Protein"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="RHAT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "H.A.T."
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="A1C" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "HbAIC"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="A1CRPD" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "HbAIC"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="LPASE" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Lipase"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CPEP" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If
							objRS2("LabLabel") = "C-pep"

							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="HDL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "HDL"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="LDL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "LDL"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If

						IF MindRS("code")="SIROL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "SIROL"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CSA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "CSA"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CSPR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "CSA"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="TACRO" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Tacro"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="FK506" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Tacro"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="MPA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "MMF"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="AFPNOT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "AFP"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CMVQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "CMV PCR"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="UBKQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "BK PCR Urine"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="BKVQNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "BK PCR Serum"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="RLEFM" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Leflunomide"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="LEFLUR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Leflunomide"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="IMMFCN" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Cylex"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="ATPLVL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Cylex"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="TPPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "24UrineProtein"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="TNEUT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "ANC"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="IPTH" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If


							objRS2("LabLabel") = "PTH"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If


							objRS2("LabLabel") = "VitD25"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If


							objRS2("LabLabel") = "VITDdihy"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CRETV" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If


							objRS2("LabLabel") = "CrClVolume"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CREPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If


							objRS2("LabLabel") = "Cr24h"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CREPU" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "SpotUrineCr"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="PCRAT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "UrinePr/Cr"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="TPPU" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "SpotUrinePr"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="CAPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 	If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Ca24h"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Ferritin"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "%Sat"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="LD" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "LD"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If
						IF MindRS("code")="HPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 		If Len(MindRS("result"))>0 then
							objRS2("LabValue") = MindRS("result")
							Else
							objRS2("LabValue") = "Pending"
							End If

							objRS2("LabLabel") = "Haptoglobin"
							objRS2("LabDate") = MindRS("collect_dttm")
        						objRS2.Update
						End If

					End If
					MindRS.MoveNext
					Loop

					'Loop through the recordset objRS adding each record to the objRS2
					Do While Not MaxRS.EOF
					'Create a new row in our recordset
     					  	 objRS2.AddNew
        			      	 objRS2("LabValue") = MaxRS("LabValue")
						objRS2("LabLabel") = MaxRS("LabType")
						objRS2("LabDate") = MaxRS("LabDate")

						objRS2.Update

					MaxRS.MoveNext
					Loop

			objRS2.Sort = "LabDate asc"

			If Request.Form("btnSubmit") = "SEND" Then

			'Save Authentication data into Transplant

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE ImmunoReview SET "

					'Add the value to the SQL string
					strSQL = strSQL & " PatientID = '"& Cstr(objRS1("PatientID"))&"'"

					strSQL = strSQL & ", RNNoteAuthenticated = '"& Cstr(UserRS("UserName"))&" "&Date &" "&Time&"'"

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




			'Create the Mindscape note

			
				 patno = "U" & Replace(objRS("HospitalNum"),"-","")
				note = "<html>"

				note = note &"<br><br>"&objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
				note = note &"<br>Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"
				note = note &"<br>Service Date: "&Date
				note = note &"<br>MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")&" on "&Date


				note = note &"<br><br><b>LABS</b>"
				Do While (not objRS2.EOF)
								note = note &"<br><i>on "&objRS2("LabDate")&" </i>"
								iDate = objRS2("LabDate")
								jDate = objRS2("LabDate")
								Do While (not objRS2.EOF) and (jDate = iDate)
								note = note &objRS2("LabLabel")&":"
								if ISNumeric(objRS2("LabValue")) then
									note = note &Round(objRS2("LabValue"),2)
									else note = note &objRS2("LabValue")
								End If
									note = note &"; "


									objRS2.MoveNext
									If not objRS2.EOF Then
									jDate = objRS2("LabDate")
									Else
									jDate = 0
									End If
									Loop
							Loop
				note = note &"<br><br><b>Order</b>"
				note = note &"<br>Given via MAX electronic order system by Dr."&objRS1("MDReview")&" on "&objRS1("ReviewDate")
				note = note &"<br>"&objRS1("RNNote")


				note = note &"<br><br><b>Signature Line</b>"
				note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
				note = note &"<br>________________________________________________"
				note = note &"<br>By: "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")
				note = note &"<br>Transplant Services<br>Box 356174<br>Seattle, WA<br><br><br>CC:"
							objRS3.Requery
							note = note &"<br>Pharm, Medications"
							note = note &"<br>Staff"
							note = note &"<br>Seattle, WA"

							Do While Not objRS3.EOF

							note = note &"<br><br>"&objRS3("FName")&" "&objRS3("LName")&", "&objRS3("Prefixe")
							if len(objRS3("Address1"))>0 then note = note &"<br>"&objRS3("Address1")
							if len(objRS3("Address2"))>0 then note = note &"<br>"&objRS3("Address2")
							note = note &"<br>"&objRS3("City")&", "&objRS3("State")&" "&objRS3("Zip")


							objRS3.MoveNext
							Loop

				note = note & "</html>"

				objRS3.Requery


							if not objRS3.EOF then
								if Len(objRS3("npi"))>0 then npi1=objRS3("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS3("PhysicianID")&" NPI is missing"
								objRS3.MoveNext
								if not objRS3.EOF then
									if Len(objRS3("npi"))>0 then npi2=objRS3("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS3("PhysicianID")&" NPI is missing"
									objRS3.MoveNext
									if not objRS3.EOF then
										if Len(objRS3("npi"))>0 then npi3=objRS3("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS3("PhysicianID")&" NPI is missing"
										objRS3.MoveNext
										if not objRS3.EOF then
											if Len(objRS3("npi"))>0 then npi4=objRS3("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS3("PhysicianID")&" NPI is missing"
											objRS3.MoveNext
											if not objRS3.EOF then
												if Len(objRS3("npi"))>0 then npi5=objRS3("npi") else missingNPI=missingNPI&vbCrlf&"PhysisicanID="&objRS3("PhysicianID")&" NPI is missing"
											End If
										End If
									End If
								End If
							End If

				'saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),"","","","","",""

				'saveNote Mid(patno,1,8),note,"TRANOP^flex","Transplant Services",objRS("TxDate"),npi1,npi2,npi3,npi4,npi5,""

				response.Write note

			Else%>
			<form action="../reports/RNImmunoMind.asp?ReviewID=<%=Request.QueryString("ReviewID")%>" method=post name=frmDisplay ID="Form1">
						<font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b>
							<input type=hidden name=txtTxID value=<%=Request.QueryString("Tx")%> >
							<input type=submit name=btnSubmit value="SEND" ></font></form>

			<%End IF
					%>


						<br><%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")%>
						<br><%="Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")&"<br>UWMC Transplant Program - Outpatient Record"%>
						<br><%="Service Date: "&Date%>
						<br><%="MAX Clinic Note authenticated by "&userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")&" on "&Date%>


						<br><br><b>LABS</b>

						<%
							Do While (not objRS2.EOF)%>
								<br><i>on <%=objRS2("LabDate")&" "%></i>
								<%iDate = objRS2("LabDate")
								jDate = objRS2("LabDate")
								Do While (not objRS2.EOF) and (jDate = iDate) %>
									<%=objRS2("LabLabel")&":"%><%if ISNumeric(objRS2("LabValue")) then response.write Round(objRS2("LabValue"),2) else response.write objRS2("LabValue")%><%="; "%>


									<%objRS2.MoveNext
									If not objRS2.EOF Then
									jDate = objRS2("LabDate")
									Else
									jDate = 0
									End If
									Loop
							Loop
						%>
						<br><br><b>Order</b>
						<br>Given via MAX electronic order system by Dr.<%=objRS1("MDReview")&" on "&objRS1("ReviewDate")%>
						<br><%=objRS1("RNNote")%>

						<br><br><b>Signature Line</b>
						<br>Electronically Reviewed/Signed On: <%=Date&" "&Time%>

						<br>________________________________________________
						<br>By: <%=userRS1("EmployFName")&" "&userRS1("EmployLName")&", "&userRS1("Prefixe")%>
						<br>Transplant Services<br>Box 356174<br>Seattle, WA

						<br>
						<br><br>CC:
						<%objRS3.Requery%>

							<br>Pharm, Medications
							<br>Staff
							<br>Seattle, WA

							<%Do While Not objRS3.EOF%>

							<br><br><%=objRS3("FName")&" "&objRS3("LName")&", "&objRS3("Prefixe")%>
							<%if len(objRS3("Address1"))>0 then response.write"<br>"&objRS3("Address1")%>
							<%if len(objRS3("Address2"))>0 then response.write"<br>"&objRS3("Address2")%>
							<br><%=objRS3("City")&", "&objRS3("State")&" "&objRS3("Zip")%>

							<%objRS3.MoveNext


							Loop


								%>


				<%	'Close and dereference database objects
					objRS3.Close
					Set objRS3 = Nothing
					Set objParm1 = Nothing
					Set objCmd1 = Nothing

					objRS1.Close
					Set objRS1 = Nothing
					MaxRS.Close
					set MaxRS = Nothing
					MindRS.Close
					set MindRS = Nothing
					MindRS1.Close
					set MindRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					objRS.Close
						Set objRS = Nothing
						Set objParm = Nothing
						Set objCmd = Nothing

						conn_mind.Close
					Set conn_mind = Nothing

					UserRS.Close
					Set UserRS=Nothing
					UserRS1.Close
					Set UserRS1=Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>