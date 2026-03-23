<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>Max: Report</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>

	<body onUnload=(radiology.close()&pathology.close())&(cardiology.close()&transcripts.close()) bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0" bottommargin="0" >



					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim adDate
					Dim objRS1
					Dim objCmd3
					Dim strSQL3
					Dim MyMail
					Dim objRS2
					Dim adLabValue
					Dim adLabDate
					Dim MaxRS
					Dim MindRS
					Dim MindRS1
					Dim adVarChar
					Dim objRS3
					Dim objRS4
					Dim objParm2
					Dim objCmd2
					Dim objParmbis
					Dim objRS1max
					Dim iDate
					Dim jDate
					Dim objCmd
					Dim objRSbis
					Dim objCmdbis
					Dim patno
					Dim note
					Dim oConn
					Dim conn_tatyana
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim adCmdText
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objCmd = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = "reportRenalNote"
					objCmd.CommandType = adCmdStoredProc

					objParm.Name = "VPID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.Form("VisitID")
					objCmd.Parameters.Append objParm

					Set objRS = objCmd.Execute

					Dim UserRS
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
						conn_tatyana.Open Session("conn_mind")


						Set objRS2 = Server.CreateObject("ADODB.Recordset")
						set MaxRS = Server.CreateObject("ADODB.Recordset")
						Set MindRS = Server.CreateObject("ADODB.Recordset")
						Set MindRS1 = Server.CreateObject("ADODB.Recordset")


							MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate between DateAdd(day,-30,'"&objRS("VisitDate")&"') and '"&objRS("VisitDate")&"' " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode IN ('NA','K','CL','CO2','URIC','CA','HCO3','MG','CRE','BUN','GLU','WBC','RBC','HB','HCT','TSH','IPTH','DOST','RREN','DREN','DSRNR','RDOST','RDSRNR','VITDT','VITD2','VITD3','RVITDO','CHOL','TRIG','HDL','LDL','MALRA','CLEAR','T3', 'T4', 'T4FR', 'A1C', 'RUCATV', 'RUCATI', 'RUEPI', 'CAPT', 'URIPT', 'CTRPT', 'CREPT', 'NAPT', 'ROXLPT','A1CRPD','UWBC','URBC', 'UBACT', 'UEPITH','UCAST','UCRST','METPT','VMAPT','ALB', 'P','GFRA','PLT','T3FR','UTPQL','RALUM', 'FER','TRSATD') AND (collect_dttm between (date('"&objRS("VisitDate")&"')-date('30 days')) and date('"&objRS("VisitDate")&"')) and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' ",conn_tatyana ,1,3
							MindRS1.open "SELECT lab_batt.specimen_type , LabDate = lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE lab_result_txt.note_no=0 and vw_lab_result_mcode.mcode IN ('VITD2','UWBC','URBC','UBACT','UEPITH','UCAST','UCRST','RDSRNR','RREN', 'GFRA','HBAG') AND (lab_batt.collect_dttm between (date('"&objRS("VisitDate")&"')-date('30 days')) and date('"&objRS("VisitDate")&"') ) and vw_lab_result_mcode.pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' ",conn_tatyana ,1,3



						adVarChar = 200

					adDate = 7


					'Our LabValue or result field
        				objRS2.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS2.Fields.Append "LabLabel",adVarChar, 20

					'Our LabDate field
        				objRS2.Fields.Append "LabDate", adDate, 50

        				'Open the recordset
					objRS2.Open

						'Loop through the recordset MindRS1 adding each record to the objRS2
					Do While Not MindRS1.EOF
					If Len(MindRS1("lab_result_txt"))>0 and Left(MindRS1("lab_result_txt"),2)<>" [" Then

						IF MindRS1("code")="VITD2" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "VITD2"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="UWBC" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "WBC"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="URBC" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "RBCUrine"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="UBACT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "Bacteria"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="UEPITH" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "Epith"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="UCAST" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "Casts"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="UCRST" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "Crystals"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="RDOST"  THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "Aldost"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="RDSRNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "ARR"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="RREN" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "Renin"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="GFRA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "GFR"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If
						IF MindRS1("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS1("lab_result_txt")

							objRS2("LabLabel") = "HBsAG"
							objRS2("LabDate") = MindRS1("LabDate")
        						objRS2.Update
						End If

				End If
					MindRS1.MoveNext
					Loop

				'Loop through the recordset MindRS adding each record to the objRS2
					Do While Not MindRS.EOF
					If Len(MindRS("result")) >0 Then
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      		objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Na"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      		objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "K"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update

						End If
						IF MindRS("code")="CL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

							objRS2("LabValue") = MindRS("result")
							objRS2("LabLabel") = "Cl"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew


							objRS2("LabValue") = MindRS("result")
							objRS2("LabLabel") = "CO2"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="URIC" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "UR. A."
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Ca"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="MG" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Mg"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="HCO3" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "HCO3"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Cr"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "BUN"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="GLU" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Gluc"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "ALB"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "P"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="GFRA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "GFR"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="WBC" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "WBC"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="RBC" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "RBC"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="PLT" THEN
							'Create a new row in our recordset
     					   	objRS2.AddNew
     					  	objRS2("LabValue") = MindRS("result")
							objRS2("LabLabel") = "PLT"
							objRS2("LabDate") = MindRS("LabDate")
        					objRS2.Update
						End If
						IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	 objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Hct"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Hgb"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="TSH" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "TSH"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="T3" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "T3"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="T3FR" THEN
							'Create a new row in our recordset
     					   	objRS2.AddNew
     					  	objRS2("LabValue") = MindRS("result")
							objRS2("LabLabel") = "T3Free"
							objRS2("LabDate") = MindRS("LabDate")
        					objRS2.Update
						End If
						IF MindRS("code")="T4" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "T4"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="T4FR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "T4Free"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="A1C" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "HBA1C"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="IPTH" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "PTH"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="RDOST" and MindRS("batt_mcode_label")="Aldosterone Renin Ratio Group" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Aldost"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="DOST" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Aldost"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="RREN" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Renin"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="DREN" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Renin"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="DSRNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "ARR"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="RDSRNR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "ARR"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "VITD25T"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="VITD2" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "VITD2"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="VITD3" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "VITD3"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "VITDdihy"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="CHOL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "CHOL"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="TRIG" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew


							objRS2("LabValue") = MindRS("result")
							objRS2("LabLabel") = "TRIG"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="HDL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "HDL"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="LDL" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "LDL"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="MALRA" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "URINE ALB/CR"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="CLEAR" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Cr Clear"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="RUCATV" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Catecholamine"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="RUCATI" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "CatechoInt"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="RUEPI" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Epinephrine"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="UTPQL" THEN
							'Create a new row in our recordset
     					   	objRS2.AddNew
     					  	objRS2("LabValue") = MindRS("result")
							objRS2("LabLabel") = "U.Protein"
							objRS2("LabDate") = MindRS("LabDate")
        					objRS2.Update
						End If
						IF MindRS("code")="CAPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Ca24h"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="URIPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "UricAcid24h"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="CTRPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Citrate24h"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="CREPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Cr24h"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="NAPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Na24h"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If

						IF MindRS("code")="ROXLPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Oxalate24h"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="A1CRPD" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "HBA1C"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="METPT" THEN
							'Create a new row in our recordset
     					   		objRS2.AddNew

        			      	 	objRS2("LabValue") = MindRS("result")

							objRS2("LabLabel") = "Metaneph"
							objRS2("LabDate") = MindRS("LabDate")
        						objRS2.Update
						End If
						IF MindRS("code")="VMAPT" THEN
							'Create a new row in our recordset
     					   	objRS2.AddNew
     					  	objRS2("LabValue") = MindRS("result")
							objRS2("LabLabel") = "VMA"
							objRS2("LabDate") = MindRS("LabDate")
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

                MaxRS.Close
					Set MaxRS = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing



					set MaxRS = Server.CreateObject("ADODB.Recordset")
				    Set MindRS = Server.CreateObject("ADODB.Recordset")


' *******************************************************************************************************
' * Step0: if save was hit from note.asp page
' *******************************************************************************************************

If Request.Form("btnSubmit")="Save Dialysis" or  Request.Form("btnSubmit")="Save No Dialysis" then

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE RenalClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", AuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", AuthenticatedDate = '"&Date &" "&Time&"'"
					strSQL = strSQL & ", Status = 'Note Created'"

					If Len(Request.Form("txtAddendum"))>0 then
					strSQL = strSQL & ", Addendum = '"& Cstr(newstr(Request.Form("txtAddendum")))&"'"
					strSQL = strSQL & ", AddendumBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", AddendumDate =  '"&Date &" "&Time&"'"
					End If

					'Set the Where clause
					strSQL = strSQL & " Where (RenalID =" & Request.Form("VisitID")&") "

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

				IF Request.Form("VisitType")="Initial"  then


					'Start building the SQL string to update insurance table
					strSQL = "UPDATE RenalInitial SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", AuthenticatedBy = '"& Cstr(UserRS("UserName"))&"'"
					strSQL = strSQL & ", AuthenticatedDate =  '"&Date &" "&Time&"'"



					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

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
				ENd IF

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from HTNAdditionalStudies where (PatientID =" & Request.QueryString("ID")&")", oConn, 1, 3

					Do While not objRS1.EOF

						'Start building the SQL string to update insurance table
						strSQL = "UPDATE HTNAdditionalStudies SET "

						'Add the value to the SQL string
						strSQL = strSQL & " AuthenticatedOn = '"&Date&"'"

						'Set the Where clause
						strSQL = strSQL & " Where (HTNStudyID =" & objRS1("HTNStudyID")&") "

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


					objRS.Requery

					Set objCmdbis = Server.CreateObject("ADODB.command")
					Set objParmbis = Server.CreateObject("ADODB.Parameter")
					Set objRSbis = Server.CreateObject("ADODB.recordset")

					Set objCmdbis.ActiveConnection = oConn
					objCmdbis.CommandText = "qProviders"
					objCmdbis.CommandType = adCmdStoredProc

					objParmbis.Name = "ID"
					objParmbis.Type = adInteger
					objParmbis.Direction = adParamInput
					objParmbis.Value = Request.QueryString("ID")

					objCmdbis.Parameters.Append objParmbis

					Set objRSbis = objCmdbis.Execute


					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3


					patno = "U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)

							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>Age: "&objRS("PatientAge")&", Gender: "&objRS("Gender")
							note = note & "<br>UWMC Nephrology - Outpatient Record"
							note = note & "<br>Service Date: "&objRS("VisitDate")
							note = note & "<br>MAX Clinic Note authenticated by "&objRS("AuthenticatedBy")&" on "&objRS("AuthenticatedDate")

							If objRS("ClinicType")="Initial" then
							note = note & "<p>NEPHROLOGY INITIAL CLINIC VISIT"

							note = note & "<p>Consult is "
							If not objRS1.EOF then
							note = note &"requested by Dr. "&objRS1("FName")&" "& objRS1("LName")
								If Len(objRS1("Address1"))>0 then
								 note = note &" of "&objRS1("Address1")&", "&objRS1("City")&" "&objRS1("state")
								Else
								note = note &" of "&objRS1("City")&" "&objRS1("state")
								End IF
							note = note &" for this " &objRS("PatientAge")&"-year-old"
							else
							note = note &" for this self-referred " &objRS("PatientAge")&"-year-old"
							End If
							if objRS("Gender")="F" then
							note = note &" female"
							 elseif objRS("Gender")="M" then
							 note = note &" male"
							End If
							note = note &" for "&objRS("InitialReason")&"."
							If Len(objRS("BPFrom"))>0 and Len(objRS("BPTo"))>0 then
							note = note &"<br>Currently, blood pressure ranges from "&objRS("BPFrom")&" to "&objRS("BPTo")&"."
							End If
							note = note &"<p>HISTORY OF PRESENT ILLNESS"
							note = note &"<br>"&objRS("ProblemReason")

							note = note &"<p>REVIEW OF SYSTEMS"


							Else

                            objRS1.Close
						    Set objRS1 = Nothing


							note = note &"<p>NEPHROLOGY CLINIC VISIT"

							note = note &"<p>IDENTIFICATION"
							note = note &"<br>A "&objRS("PatientAge")&"-year-old"
							if objRS("Gender")="F" then
							note = note &" female"
							 elseif objRS("Gender")="M" then
							 note = note &" male"
							End If
								If len(objRS("ReturnReason"))>0 then
								note = note &" returns to clinic for "&objRS("ReturnReason")&"."
								Else
								note = note &" returns to clinic for renal follow-up appointment."

								End If


							note = note &"<p>SUBJECTIVE"
							If Len(objRS("BPAtHome"))>0 then
							note = note &"<br>The patient is "&objRS("BPAtHome")&" blood pressure "&objRS("BPFrequency")&" at home. "
							End If
							If Len(objRS("BPFrom"))>0 and Len(objRS("BPTo"))>0 then
							note = note &"<br>When checked blood pressure ranges from "&objRS("BPFrom")&" to "&objRS("BPTo")&". "
							End If
							If Len(objRS("BPReadings"))>0 then
							note = note &"Most readings are "&objRS("BPReadings")&"."
							End IF
							note = note &"<br>"&objRS("ProblemReason")
							note = note &"<p>REVIEW of SYSTEMS"

							End If

							If len(objRS("SkinOther"))>0 or len(objRS("Skin"))>0 then
							note = note &"<br>The patient has "&objRS("Skin")&" skin"
							note = note &" "&objRS("SkinOther")&"."
							End IF

							If objRS("Cough")="Yes" or objRS("Atelectasis")="Yes" or objRS("ShortBreath")="Yes" or objRS("Orthopnea")="Yes" or Len(objRS("Respiratory"))>0 or objRS("LossAppetite")="Yes" or objRS("Nausea")="Yes" or objRS("Vomiting")="Yes" or objRS("Diarrhea")="Yes" or objRS("Constipation")="Yes" or Len(objRS("Gastro"))>0 or objRS("Palpitations")="Yes" or objRS("ChestPain")="Yes" or objRS("Edema")="Yes" or Len(objRS("Cardiovascular"))>0 or objRS("KidneyPain")="Yes" or objRS("BLoodUrine")="Yes" or objRS("Nocturia")="Yes" or objRS("Dysuria")="Yes" or Len(objRS("Uro"))>0 or objRS("Syncope")="Yes" or objRS("AltConscious")="Yes" or objRS("Headaches")="Yes" or Len(objRS("Nervous"))>0 or objRS("MusclePain")="Yes" or objRS("Fatigue")="Yes" or objRS("MuscleCramps")="Yes" or Len(objRS("Cramps"))>0 or Len(objRS("Musculos"))>0 or objRS("SleepDisturb")="Yes" or objRS("Nightmares")="Yes" or objRS("DifficultSleep")="Yes" or objRS("SleepApnea")="Yes" or Len(objRS("Apnea"))>0 or objRS("Malaise")="Yes" or objRS("Sweating")="Yes" or objRS("Weakness")="Yes" or objRS("VisionChange")="Yes" or Len(objRS("Eyes"))>0 or Len(objRS("OtherProblem"))>0 then

							note = note &"<br>The patient complains of: "

								If objRS("Cough")="Yes" then  note = note &"cough, "
								If objRS("Atelectasis")="Yes" then note = note &"atelectasis, "
								If objRS("ShortBreath")="Yes" then note = note &"shortness of breath, "
								If objRS("Orthopnea")="Yes" then note = note &"Orthopnea, "
								If Len(objRS("Respiratory"))>0 then note = note &objRS("Respiratory")&", "
								If objRS("LossAppetite")="Yes" then note = note &"loss in appetite, "
								If objRS("Nausea")="Yes" then note = note &"nausea, "
								If objRS("Vomiting")="Yes" then note = note &"vomiting, "
								If objRS("Diarrhea")="Yes" then note = note &"diarrhea, "
								If objRS("Constipation")="Yes" then note = note &"constipation, "
								If Len(objRS("Gastro"))>0 then note = note &objRS("Gastro")&", "
								If objRS("Palpitations")="Yes" then note = note &"palpitations, "
								If objRS("ChestPain")="Yes" then note = note &"chest pain, "
								If objRS("Edema")="Yes" then note = note &"edema, "
								If Len(objRS("Cardiovascular"))>0 then note = note &objRS("Cardiovascular")&", "
								If objRS("KidneyPain")="Yes" then note = note &"kidney pain, "
								If objRS("BLoodUrine")="Yes" then note = note &"blood in urine, "
								If objRS("Nocturia")="Yes" then note = note &"nocturia, "
								If objRS("Dysuria")="Yes" then note = note &"dysuria, "
								If Len(objRS("Uro"))>0 then note = note &objRS("Uro")&", "
								If objRS("Syncope")="Yes" then note = note &"syncope, "
								If objRS("AltConscious")="Yes" then note = note &"altered consciousness, "
								If objRS("Headaches")="Yes" then note = note &"headaches, "
								If Len(objRS("Nervous"))>0 then note = note &objRS("Nervous")&", "
								If objRS("MusclePain")="Yes" then note = note &"muscle pain, "
								If objRS("Fatigue")="Yes" then note = note &"fatigue, "
								If objRS("MuscleCramps")="Yes" then note = note &"muscle cramps "
								If Len(objRS("Cramps"))>0 then note = note &" in "&objRS("Cramps")&", "
								If Len(objRS("Musculos"))>0 then note = note &objRS("Musculos")&", "
								If objRS("SleepDisturb")="Yes" then note = note &"sleeping disturbance, "
								If objRS("Nightmares")="Yes" then note = note &"nightmares, "
								If objRS("DifficultSleep")="Yes" then note = note &"sleep problems, "
								If objRS("SleepApnea")="Yes" then note = note &"sleep apnea, "
								If Len(objRS("Apnea"))>0 then note = note &objRS("Apnea")&", "
								If objRS("Malaise")="Yes" then note = note &"malaise, "
								If objRS("Sweating")="Yes" then note = note &"sweating, "
								If objRS("Weakness")="Yes" then note = note &"weakness, "
								If objRS("VisionChange")="Yes" then note = note &"change in vision, "
								If Len(objRS("Eyes"))>0 then note = note &objRS("Eyes")&". "

								if Len(objRS("OtherProblem"))>0 then note = note &"<br>And complains of "&objRS("OtherProblem")&"."
							End IF
								If len(objRS("Statement"))>0 then
									If objRS("ReviewNegative")="Yes" then
									note = note &"<br>"&objRS("Statement")&" and remaining review of systems is negative."
									Else
									note = note &"<br>"&objRS("Statement")&"."
									End If
								ELse
									If objRS("ReviewNegative")="Yes" then note = note &"<br>Other than above, remaining review of systems is negative."
								End If


							If objRS("ClinicType")="Initial" then
							note = note &"<p>PAST MEDICAL HISTORY"
								If len(objRS("MedHx"))>0 then note = note &"<br>"&objRS("MedHx")&"."
								If objRS("Hysterectomy")="Yes" then note = note &"<br>Hysterectomy performed "&objRS("HysterDate")&"."
								If objRS("Oophorectomy")="Yes" then note = note &"<br>Oophorectomy performed "&objRS("OophorDate")&"."
								If objRS("Salpingectomy")="Yes" then note = note &"<br>Salpingectomy performed "&objRS("SalpingDate")&"."
								If len(objRS("SurgHx"))>0 then note = note &"<br>"&objRS("SurgHx")&"."
							End If

							note = note &"<p>CURRENT MEDICATIONS"
								Set objRS3= Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3
								If objRS3.EOF then
									note = note &"<br>None "
								Else
								Do While Not objRS3.EOF
									note = note &"<br> "&objRS3("Medication")&" "&objRS3("Dose")&" "&objRS3("Comment")
								objRS3.MoveNext
								Loop

								End If

								objRS3.Close
								Set objRS3 = Nothing

					If Request.Form("btnSubmit")="Save Dialysis" then

								Set objRS3= Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * From Dialysis Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3



								If not objRS3.EOF then

								Set objRS4 = Server.CreateObject("ADODB.Recordset")
						        objRS4.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabNum= '170' order by LabDate desc" , oConn, 1, 3


							    note = note &"<p>DIALYSIS-RELATED ISSUES"

								note = note &"<br> "
								If len(objRS3("Frequency"))>0 then note = note &"The patient dialyzes "&objRS3("Frequency")&". "
						        if Len(objRS3("DurationHours"))>0 then note = note &"Dialysis time: "&objRS3("DurationHours")&" hours. "
						        If Len(objRS3("Dialyzer"))>0 then note = note &"Dialyzer: "&objRS3("Dialyzer")
						        if len(objRS3("KDialysate"))>0 or Len(objRS3("CaDialysate"))>0 or Len(objRS3("HCO3Dialysate"))>0 then note = note &" and dialysate "
						        if Len(objRS3("KDialysate"))>0 then note = note &objRS3("KDialysate")&" potassium, "
						        if Len(objRS3("CaDialysate"))>0 then note = note &objRS3("CaDialysate")&" calcium, "
					        	if Len(objRS3("HCO3Dialysate"))>0 then note = note &objRS3("HCO3Dialysate")&" bicarb. "
					        	if len(objRS3("BloodFlowQB"))>0 then note = note &"Blood flow: "&objRS3("BloodFlowQB")&" ml/min. "
					        	if not objRS4.EOF then note = note &"Last eKt/V: "&objRS4("LabValue")&" on "&objRS4("LabDate")&". "


					        	'Close and dereference database objects
						        objRS4.Close
						        Set objRS4 = Nothing

						        Set objRS4= Server.CreateObject("ADODB.Recordset")
						        objRS4.Open "Select * From DialysisSession Where PatientID="&Request.QueryString("ID")&" order by BPDate desc" , oConn, 1, 3
						        If not objRS4.EOF then
						        if Len(objRS4("PreDialysisBP"))>0 then note = note &"Pre dialysis blood pressure: "&objRS4("PreDialysisBP")
						        if len(objRS4("PostDialysisBP"))>0 then note = note &" and post dialysis blood pressure: "&objRS4("PostDialysisBP")&". "
						        if len(objRS4("DryWeight"))>0 then note = note &"Dry weight: "&objRS4("DryWeight")&" kilograms. "
                                if len(objRS4("PostDialysisWeight"))>0 then note = note &"Post dialysis weight: "&objRS4("PostDialysisWeight")&" kilograms. "
                                if len(objRS4("VP@QB200"))>0 then note = note &"Venous pressure with blood flow of 200: "&objRS4("VP@QB200")&" mmHg. "
                                End If

						        'Close and dereference database objects
						        objRS4.Close
						        Set objRS4 = Nothing

                                If len(objRS3("TypePeritoneal"))>0 then note = note &"The type of peritoneal dialysis: "&objRS3("TypePeritoneal")&". "
						        If len(objRS3("TotalLperDay"))>0 then note = note &"Total liters per day: "&objRS3("TotalLperDay")&". "
					        	if Len(objRS3("UF"))>0 then note = note &"Total UF: "&objRS3("UF")&" l/day. "
						        if Len(objRS3("LastInflow"))>0 then note = note &"<br>The last inflow: "&objRS3("LastInflow")&". "
						        if Len(objRS3("FirstOutflow"))>0 then note = note &"The first outflow volume: "&objRS3("FirstOutflow")&". "
						        if Len(objRS3("NumCycle"))>0 then note = note &"<br>The number of cycles: "&objRS3("NumCycle")&". "
						        if Len(objRS3("DwellTime"))>0 then note = note &"<br>The dwell time: "&objRS3("DwellTime")&" minutes. "
						        if Len(objRS3("PET"))>0 then note = note &"<br>PET: "&objRS3("PET")&". "
						        if Len(objRS3("PDLocation"))>0 then note = note &"<br>PD Location: "&objRS3("PDLocation")&". "
						        if Len(objRS3("PDLocationOther"))>0 then note = note &"<br>PD Location: "&objRS3("PDLocationOther")&". "
						        if Len(objRS3("PDExitSite"))>0 then note = note &"<br>Exit site: "&objRS3("PDExitSite")&". "
						        if Len(objRS3("PDTunnel"))>0 then note = note &"<br>Tunnel: "&objRS3("PDTunnel")&". "
						        if Len(objRS3("OtherPeritoneal"))>0 then note = note &"<br>Others: "&objRS3("OtherPeritoneal")&". "

								End If

								objRS3.Close
								Set objRS3 = Nothing
				End If


							If objRS("ClinicType")="Initial" then

							note = note &"<p>FAMILY HISTORY"
							If len(objRS("Daughters"))>0 then note = note &"<br>Daughters: "&objRS("Daughters")
							If len(objRS("Sons"))>0 then note = note &"<br>Sons: "&objRS("Sons")
							If len(objRS("Grandchildren"))>0 then note = note &"<br>Grand children: "&objRS("Grandchildren")
							If len(objRS("Father"))>0 then note = note &"<br>Father: "&objRS("Father")
							If len(objRS("Mother"))>0 then note = note &"<br>Mother: "&objRS("Mother")
							If len(objRS("Sisters"))>0 then note = note &"<br>Sisters: "&objRS("Sisters")
							If len(objRS("Brothers"))>0 then note = note &"<br>Brothers: "&objRS("Brothers")
							If len(objRS("UnclesAunts"))>0 then note = note &"<br>Uncles/Aunts: "&objRS("UnclesAunts")
							If len(objRS("GrandParentsMat"))>0 then note = note &"<br>Grand Parents Maternal: "&objRS("GrandParentsMat")
							If len(objRS("GrandParentsPat"))>0 then note = note &"<br>Grand Parents Paternal: "&objRS("GrandParentsPat")

							end If

							note = note &"<p>SOCIAL HISTORY"
							If len(objRS("EmployStatus"))>0 then note = note &"<br>Employment/Occupation: "&objRS("EmployStatus")
							If len(objRS("Occupation"))>0 then note = note &" as "&objRS("Occupation")
							If len(objRS("MaritalStatus"))>0 then note = note &"<br>Marital Status: "&objRS("MaritalStatus")
							If len(objRS("HardLiquor"))>0 or len(objRS("Wine"))>0 or len(objRS("Beer"))>0 then note = note &"<br>Alcohol intake: "
							If len(objRS("Wine"))>0 then note = note &objRS("Wine")&" glasses of wine per "&objRS("WinePer")&". "
							If len(objRS("Beer"))>0 then note = note &objRS("Beer")&" cans of beer per "&objRS("BeerPer")&". "
							If len(objRS("HardLiquor"))>0 then note = note &objRS("HardLiquor")&" of hard liquor per "&objRS("HardLiquorPer")&". "
							If len(objRS("Tobacco"))>0 then note = note &"<br>Tobacco history: "&objRS("Tobacco")&"."
							If len(objRS("Drugs"))>0 then note = note &"<br>Illicit drugs: "&objRS("Drugs")&"."
							If len(objRS("Coffee"))>0 then note = note &"<br>Coffee: "&objRS("Coffee")&"."
							If len(objRS("Tea"))>0 then note = note &"<br>Tea: "&objRS("Tea")&"."
							If len(objRS("Juice"))>0 then note = note &"<br>Juices: "&objRS("Juice")&" glasses per day."
							If len(objRS("Cola"))>0 then note = note &"<br>Colas: "&objRS("Cola")&"."
							If len(objRS("Pop"))>0 then note = note &"<br>Pop: "&objRS("Pop")&"."
							If len(objRS("DietSodium"))>0 then note = note &"<br>Diet-sodium intake: "&objRS("DietSodium")
							If len(objRS("DietSodiumOther"))>0 then note = note &", "&objRS("DietSodiumOther")&"."
							If len(objRS("CannedFoods"))>0 then note = note &"<br>Canned foods: "&objRS("CannedFoods")&"."
							If len(objRS("FastFoods"))>0 then note = note &"<br>Fast foods: "&objRS("FastFoods")&"."
							If len(objRS("EatingOut"))>0 then note = note &"<br>Eating out: "&objRS("EatingOut")&"."
							If len(objRS("PO4Intake"))>0 then note = note &"<br>PO4 intake: "&objRS("PO4Intake")&"."
						    If len(objRS("SaltIntake"))>0 then note = note &"<br>Salt intake: "&objRS("SaltIntake")&"."
						    If len(objRS("IDWG"))>0 then note = note &"<br>IDWG: "&objRS("IDWG")&"."
						    If len(objRS("Exercise"))>0 then note = note &"<br>Exercise: "&objRS("Exercise")&"."

							note = note &"<p>PROBLEM LIST"
							note = note &"<br>"&objRS("ProblemList")

							note = note &"<p>OBJECTIVE"
							note = note &"<br>GENERAL: "&objRS("Appearance") &" "
							if objRS("Gender")="F" then note = note &"female "
							if objRS("Gender")="M" then note = note &"male "
							If objRS("MoodAlert")="Yes" then note = note &"alert, "
							If objRS("MoodOriented")="Yes" then note = note &"oriented, "
							If objRS("MoodAnxious")="Yes" then note = note &"anxious, "
							If objRS("MoodConfused")="Yes" then note = note &"confused, "
							If objRS("MoodAcuteDistress")="Yes" then note = note &"in acute distress, "
							If objRS("MoodNoAcuteDistress")="Yes" then note = note &"no acute distress, "
							note = note &"VITAL SIGNS: "
							If len(objRS("WeightLbs"))>0 or len(objRS("Weightkg"))>0 then note = note &"Weight "
							If len(objRS("WeightLbs"))>0 then note = note &""&objRS("WeightLbs")&" lb. "
							If len(objRS("Weightkg"))>0 then note = note &""&objRS("WeightKg")&" kg. "
							If len(objRS("HeightIn"))>0 then note = note &"Height "&objRS("HeightIn")&" inches. "
							If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then note = note &"BMI "&Round(CDbl( objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)&". "
							note = note &"Blood pressure "
							If len(objRS("BPLArm1"))>0 then note = note &"left arm "&objRS("BPLArm1")
							If len(objRS("BPLArm2"))>0 then note = note &", "&objRS("BPLArm2")
							If len(objRS("BPLArm3"))>0 then note = note &" and "&objRS("BPLArm3")&". "
							If len(objRS("BPRArm1"))>0 then note = note &"Right arm "&objRS("BPRArm1")
							If len(objRS("BPRArm2"))>0 then note = note &", "&objRS("BPRArm2")
							If len(objRS("BPRArm3"))>0 then note = note &" and "&objRS("BPRArm3")&". "
							If len(objRS("Respiration"))>0 then note = note &"Respiration "&objRS("Respiration")&". "
							note = note &"Pulse "
							If len(objRS("PulseR"))>0 then note = note &"R "&objRS("PulseR")&". "
							If len(objRS("PulseL"))>0 then note = note &"L "&objRS("PulseL")&". "
							note = note &"HEENT: "
							if len(objRS("Fundi"))>0 or len(objRS("FundiPickList"))>0 then note = note &"Fundi "
							If objRS("FundiNotSeen")="Yes" then note = note &"not seen clearly, "
							If len(objRS("FundiPickList"))>0 then note = note &objRS("FundiPickList")&". "
							if len(objRS("Fundi"))>0 then note = note &objRS("Fundi")&". "

							If len(objRS("GRade"))>0 then note = note &"Grade "&objRS("Grade")&". "
							If len(objRS("Sclera"))>0 or len(objRS("ScleraDetail"))>0 then note = note &"Sclera "&objRS("Sclera")
							If len(objRS("ScleraDetail"))>0 then note = note &", "&objRS("ScleraDetail")&". " Else if len(objRS("Sclera"))>0 then note = note &". "
							If len(objRS("Conjunctiva"))>0 or len(objRS("ConjunctivaDetail"))>0 then note = note &"Conjunctiva "&objRS("Conjunctiva")
							If len(objRS("ConjunctivaDetail"))>0 then note = note &", "&objRS("ConjunctivaDetail")&". " Else if len(objRS("Conjunctiva"))>0 then note = note &". "
							If len(objRS("Oropharynx"))>0 or len(objRS("OropharynxDetail"))>0 then note = note &"Oropharynx "&objRS("Oropharynx")
							If len(objRS("OropharynxDetail"))>0 then note = note &", "&objRS("OropharynxDetail")&". " Else if len(objRS("Oropharynx"))>0 then note = note &". "
							If len(objRS("Neck"))>0 then note = note &"Neck "&objRS("Neck")&". "
							If len(objRS("LymphNodes"))>0 then note = note &"Lymphadenopathy "&objRS("LymphNodes")&". "
							If len(objRS("CarotidBruitL"))>0 or len(objRS("CarotidBruitLDetail"))>0 then note = note &"Carotid bruit L "&objRS("CarotidBruitL")
							If len(objRS("CarotidBruitLDetail"))>0 then note = note &", "&objRS("CarotidBruitLDetail")&". " Else if len(objRS("CarotidBruitL"))>0 then note = note &". "
							If len(objRS("CarotidBruitR"))>0 or len(objRS("CarotidBruitRDetail"))>0 then note = note &"Carotid bruit R "&objRS("CarotidBruitR")
							If len(objRS("CarotidBruitRDetail"))>0 then note = note &", "&objRS("CarotidBruitRDetail")&". " Else if len(objRS("CarotidBruitR"))>0 then note = note &". "
							If len(objRS("Thyroid"))>0 or len(objRS("ThyroidDetail"))>0 then note = note &"Thyroid "&objRS("Thyroid")
							If len(objRS("ThyroidDetail"))>0 then note = note &", "&objRS("ThyroidDetail")&". " Else if len(objRS("Thyroid"))>0 then note = note &". "
							If len(objRS("JVP"))>0 or len(objRS("JVPDetail"))>0 then note = note &"JVP "&objRS("JVP")
							If len(objRS("JVPDetail"))>0 then note = note &", "&objRS("JVPDetail")&". " Else if len(objRS("JVP"))>0 then note = note &". "
							note = note &"CARDIAC: "
							If len(objRS("CardiacS1"))>0 then note = note &"S1 "&objRS("CardiacS1")&", "
							If len(objRS("CardiacS2"))>0 then note = note &"S2 "&objRS("CardiacS1")&", "
							If objRS("CardiacRub")="Yes" then note = note &"rub, "
							If objRS("CardiacGallop")="Yes" then note = note &"gallop, "
							If objRS("CardiacMurmur")="Yes" then note = note &"murmur, "
							If len(objRS("CardiacDetail"))>0 then note = note &objRS("CardiacDetail")&". "
							If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then note = note &"LUNGS: "&objRS("LungsSound")
							If len(objRS("LungsSoundDetail"))>0 then note = note &", "&objRS("LungsSoundDetail")
							If len(objRS("Lungs"))>0 then note = note &", "&objRS("Lungs")
							If len(objRS("LungsDetail"))>0 then note = note &", "&objRS("LungsDetail")&". " Else If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then note = note &". "
							If len(objRS("Abdomen"))>0 or len(objRS("AbdomenDetail"))>0  then note = note &"ABDOMEN: "&objRS("Abdomen")
							If len(objRS("Abdomendetail"))>0 then note = note &", "&objRS("Abdomendetail")&". " Else If len(objRS("Abdomen"))>0 then note = note &". "
							If len(objRS("Liver"))>0 or len(objRS("LiverDetail"))>0 then note = note &"Liver "&objRS("Liver")
							If len(objRS("Liverdetail"))>0 then note = note &", "&objRS("Liverdetail")&". " Else If len(objRS("Liver"))>0 then note = note &". "
							If len(objRS("Bowel"))>0 then note = note &"Bowel sounds "&objRS("Bowel")
							If len(objRS("Boweldetail"))>0 then note = note &", "&objRS("Boweldetail")&". " Else If len(objRS("Bowel"))>0 then note = note &". "
							If len(objRS("Renal"))>0 then note = note &"Renal bruit "&objRS("Renal")
							If len(objRS("Renaldetail"))>0 then note = note &", "&objRS("Renaldetail")&". " Else If len(objRS("Renal"))>0 then  note = note &". "
							If len(objRS("Neuro"))>0 or len(objRS("NeuroDetail"))>0 then note = note &"NEUROLOGIC: Cranial nerves "&objRS("Neuro")
							If len(objRS("NeuroDetail"))>0 then note = note &", "&objRS("NeuroDetail")&". " Else If len(objRS("Neuro"))>0 then  note = note &". "
							If len(objRS("Reflex"))>0 then note = note &"Reflexes "&objRS("Reflex")
							If len(objRS("Reflexdetail"))>0 then note = note &", "&objRS("Reflexdetail")&". " Else if len(objRS("Reflex"))>0 then note = note &". "
							If len(objRS("RectalDeferred"))>0 then note = note &"RECTAL/PELVIC: "&objRS("RectalDeferred")&" "&objRS("RectalDetail")&". "
							If len(objRS("Extremity"))>0 or len(objRS("ExtremityDetail"))>0 then note = note &"EXTREMITIES: "&objRS("Extremity")
							If len(objRS("Extremitydetail"))>0 then note = note &", "&objRS("Extremitydetail")&". " Else If len(objRS("Extremity"))>0 then  note = note &". "
							If len(objRS("PulsePopL"))>0 or len(objRS("PulsePopR"))>0  then note = note &"PULSES POPLITEAL: "
							If len(objRS("PulsePopL"))>0 then note = note &"L "&objRS("PulsePopL")&". "
							If len(objRS("PulsePopR"))>0 then note = note &"R "&objRS("PulsePopR")&". "
							If len(objRS("PulseDorsalL"))>0 or len(objRS("PulseDorsalR"))>0  then note = note &"PULSES DORSALIS PEDIS: "
							If len(objRS("PulseDorsalL"))>0 then note = note &"L "&objRS("PulseDorsalL")&". "
							If len(objRS("PulseDorsalR"))>0 then note = note &"R "&objRS("PulseDorsalR")&". "

							If len(objRS("ExamOther"))>0 then note = note &"OTHER: "&objRS("ExamOther")&". "

							If objRS("ClinicType")="Initial" then
							note = note &"<p>REVIEW OF OUTSIDE RECORDS"
								Set objRS3= Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS("VisitDate")&"' order by LabDate" , oConn, 1, 3
								if not objRS3.EOF then

									Do While Not objRS3.EOF
									iDate=objRS3("LabDate")
									jDate=objRS3("LabDate")
									note = note &"<br>Labs: "&iDate
										DO while iDate=jDate
										note = note &", "&objRS3("LabType")&": "&objRS3("LabValue")
										objRS3.MoveNext
										If not objRS3.EOF Then
										jDate = objRS3("LabDate")
										Else
										jDate = 0
										End If
										Loop

									Loop
								End If
								objRS3.Close
								Set objRS3 = Nothing
							End If

						if not objRS2.EOF then
							note = note &"<p>LABORATORY DATA SINCE "
							If Len(Request.Form("LabsFrom"))>0 then
							note = note &Request.Form("LabsFrom")
							Else
							note = note &"Last Month"
							End IF
						Do While (not objRS2.EOF)
							note = note &"<br><i>on "&objRS2("LabDate")&"</i> "
							iDate = objRS2("LabDate")
							jDate = objRS2("LabDate")
							Do While (not objRS2.EOF) and (jDate = iDate)
							note = note &objRS2("LabLabel")&": "
							if ISNumeric(objRS2("LabValue")) then
							note = note &Round(objRS2("LabValue"),2)&"; "
							else
							note = note &objRS2("LabValue")&"; "
							End If


							objRS2.MoveNext
							If not objRS2.EOF Then
							jDate = objRS2("LabDate")
							Else
							jDate = 0
							End If
							Loop
						Loop

						objRS2.MoveFirst
						End IF



								Set objRS3= Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select * From HTNAdditionalStudies Where PatientID="&Request.QueryString("ID")&" and StudyDate<='"&objRS("VisitDate")&"' and Len(AuthenticatedOn)>0 order by StudyDate" , oConn, 1, 3
								If not objRS3.EOF then
								note = note &"<p>TESTS"
								Do While Not objRS3.EOF
								if objRS3("Study")="Other specify" then
								note = note &"<br> "&objRS3("Other")&": "&objRS3("StudyDate")&" - "&objRS3("Findings")

								Else
								note = note &"<br> "&objRS3("Study")&" "&objRS3("Other")&": "&objRS3("StudyDate")&" - "&objRS3("Findings")
								End If
								objRS3.MoveNext
								Loop

								End If
								objRS3.Close
								Set objRS3 = Nothing

							note = note &"<p>DIAGNOSIS"
							If len(objRS("PrimDx"))>0 then note = note &"<br>Primary Diagnosis: "&objRS("PrimDx")
							If len(objRS("SecDx"))>0 then note = note &"<br>Secondary Diagnosis: "&objRS("SecDx")
							If len(objRS("OtherDx"))>0 then note = note &"<br>Other Diagnosis: "&objRS("OtherDx")


							note = note &"<p>ASSESSMENT AND PLAN"

				If Request.Form("btnSubmit")="Save Dialysis" then
				            note = note &"<br />a. Access: "&objRS("Access")&"; "&objRS("AccessManagmt")
							note = note &"<br />b. Dialysis Dose: "
							MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '174' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3

							if not MaxRS.EOF then
							     adLabDate = MaxRS("LabDate")
							     adLabValue = MaxRS("LabValue")


							 note = note &"SpKt/V: "
							    if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close

							note = note &objRS("DialysisDose")&" "&objRS("AdequacyDialysis")

                            note = note &"<br />c. Fluid & BP Control: "
                            Set objRS1 = Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select top 3 * from DialysisSession Where (PatientID =" & Request.QueryString("ID")&") and BPDate<'"&objRS("VisitDate")&"' order by BPDate desc", oConn, 1, 3
					         note = note &"Predialysis BP readings: "
					         Do While not objRS1.EOF
						        note = note &objRS1("PreDialysisBP")&" (<i>"&objRS1("BPDate")&"</i>); "


						        objRS1.MoveNext
							    Loop
							    objRS1.Close
		                        Set objRS1 = Nothing


                            note = note &objRS("FluidBP")&" "&objRS("FluidBPManagmt")
                            note = note &"<br>d. Bone & Mineral Metabolism: "
                            MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '10' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='CA' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If


							  note = note &"Ca: "
							   if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close
					         MindRS.Close

					          MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '11' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='P' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If

							  note = note &"P: "
							   if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close
					         MindRS.Close
					           MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '74' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='IPTH' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If

							   note = note &"PTH: "
							   if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close
					         MindRS.Close

                        note = note &objRS("BoneMinMetabolism")


                        note = note &"<br />e. Anemia: "

						MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '94' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='HB' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							 note = note &"Hgb: "
							   if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close
					         MindRS.Close
				            MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '54' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='FER' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  note = note &"Ferritin: "
							   if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close
					         MindRS.Close
					         MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '53' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='TRSATD' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							 note = note &"TSAT: "
							   if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close
					         MindRS.Close

						        Set objRS4= Server.CreateObject("ADODB.Recordset")
								objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Medication = 'Epogen' and StartDate<='"&objRS("VisitDate")&"' order by StartDate desc" , oConn, 1, 3

								    if not objRS4.EOF then
									note = note &objRS4("Medication")&" "&objRS4("Dose")&" "&objRS4("Comment")&". "
								    End If

								objRS4.Close
								Set objRS4 = Nothing


						 note = note &objRS("AnemiaManagmt")
                        note = note &"<br />f. Nutrition: "
                        MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '27' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='ALB' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							   note = note &"Alb: "
							   if ISNumeric(adLabValue) then
							        note = note &Round(adLabValue,2)
							     else
							        note = note &adLabValue
							     End If
                             note = note &"(<i>"
                                if Len(adLabDate)>11 then
                                    note = note &Left(adLabDate,Len(adLabDate)-11)&")</i>; "
                                else
                                     note = note &adLabDate&")</i>; "
                                 End If
                              End If
                             MaxRS.Close
					         MindRS.Close

                        note = note &objRS("Nutrition")
                        note = note &"<br />g. Others: "&objRS("OtherDialysisDx")

              End If


                        If objRS("ClinicType")="Initial" then
						    if  objRS("WeightLoss") or objRS("DietChange") or objRS("AlcoholLimit") or objRS("CaffeineLimit") or objRS("SmokingStop") or objRS("RelaxTech") then
						    note = note &"<br>Long discussion regarding: "
						    if objRS("WeightLoss") or objRS("DietChange") or objRS("AlcoholLimit") or objRS("CaffeineLimit") or objRS("SmokingStop") or objRS("RelaxTech") then note = note &"Lifestyle modifications including "
						    if objRS("WeightLoss") then note = note &"weight reduction, "
						    if objRS("DietChange") then note = note &"dietary changes to "&objRS("DietChangeDetail")&", "
						    if objRS("AlcoholLimit") then note = note &"moderation of alcohol intake, "
						    if objRS("CaffeineLimit") then note = note &"moderation of caffeine intake, "
						    if objRS("SmokingStop") then note = note &"cessation of smoking, "
						    if objRS("RelaxTech") then note = note &"self relaxation techniques, "
						    end If


						    if objRS("AldReninLab") or  objRS("RenalLab") or objRS("CBCLab") or objRS("PTHLab") or objRS("LipidLab") or objRS("UricAcidLab") or objRS("SerumGlucLab") or objRS("HbA1cLab") or len(objRS("BloodWorkLab"))>0 then
						    note = note &"<br>Blood work recommanded: "
						     if objRS("AldReninLab") then note = note &"Aldosterone Renin Ratio, "
						      if objRS("RenalLab") then note = note &"Renal Panel, "
						       if objRS("CBCLab") then note = note &"CBC, "
						        if objRS("PTHLab") then note = note &"PTH Level, "
						         if objRS("LipidLab") then note = note &"Lipid Profile, "
						          if objRS("UricAcidLab") then note = note &"Uric Acid, "
						           if objRS("SerumGlucLab") then note = note &"Serum Glucose, "
						            if objRS("HbA1cLab") then note = note &"HbA1c, "
						            if len(objRS("BloodWorkLab"))>0  then note = note &objRS("BloodWorkLab")
						    end if
						    if objRS("UrineLab") or  objRS("ProteinLab") or objRS("CrClearLab") or objRS("CatecholLab") or objRS("VMALab") or objRS("UACRLab") or objRS("StoneFormLab") then
						     note = note &"<br>Urine work recommanded: "
						     if objRS("UrineLab") then note = note &"Urine Analysis, "
						      if objRS("ProteinLab") then note = note &"24h Protein, "
						       if objRS("CrClearLab") then note = note &"Cr Clearance, "
						        if objRS("CatecholLab") then note = note &"Catecholamines, "
						         if objRS("VMALab") then note = note &"VMA, "
						         if objRS("UACRLab") then note = note &"UACR, "
						          if objRS("StoneFormLab") then note = note &"Stone Formers Panel, "
						    end if
						    if objRS("NorcholScan") or  objRS("MRIScan") or objRS("CTScan") or objRS("USscan") or objRS("EKG") or objRS("Monitor24hBP") or objRS("Bioz") or objRS("UltraCom") or  objRS("ArtCompliance") or len(objRS("Scan"))>0 then
						     note = note &"<br />Scans recommanded: "
						     if objRS("NorcholScan") then note = note &"Norcholesterol, "
						      if objRS("MRIScan") then note = note &"MRI, "
						       if objRS("CTScan") then note = note &"CT, "
						        if objRS("USscan") then note = note &"Ultra Sound, "
						         if objRS("EKG") then note = note &"EKG, "
						          if objRS("Monitor24hBP") then note = note &"24hour Blood Pressure Monitoring, "
						           if objRS("BioZ") then note = note &"Bio-Z, "
						            if objRS("UltraCom") then note = note &"Ultra-Com, "
						             if objRS("ArtCompliance") then note = note &"Arterial Compliance, "
						            if len(objRS("Scan"))>0  then note = note & objRS("Scan")
						    end if
						     if  objRS("NurseTeaching") or objRS("PharmConsult") or objRS("DietaryConsult") or objRS("SWConsult") or objRS("RelaxConsult") then
						    note = note &" <br />Team Consult recommanded: "
						     if objRS("NurseTeaching") then note = note &"Nurse teaching, "
						      if objRS("PharmConsult") then note = note &"Pharmacy Consult, "
						       if objRS("DietaryConsult") then note = note &"Dietary Consult, "
						        if objRS("SWConsult") then note = note &"Social Work Consult, "
						         if objRS("RelaxConsult") then note = note &"Relaxation-Yoga Consult, "
						    end if



					    	end if

                        note = note &"<br>"&objRS("AssessPlan")




							If len(objRS("ResidentCosign"))>0 then
							note = note &"<p>ATTENDING STATEMENT"
							note = note &"<br>I saw the patient with Dr. "&objRS("ResidentCosign")&" and I agree with the findings and plan as documented in this note."
							note = note &"<br><br>Date of Service: "&objRS("VisitDate")
							End IF

							note = note &"<p>SIGNATURE LINE"
							If len(objRS("ResidentCosign"))>0 then
							note = note &"<br>"&objRS("ResidentCosign")&", MD"
							note = note &"<br>Resident, UWMC"
							note = note &"<br>Box 354760"
							note = note &"<br>Seattle, WA"
							End If
							If len(objRS("ResidentCosign"))>0 then
							note = note &"<br><br>Co-Signed on: "&objRS("AuthenticatedDate")
							Else
							note = note &"<br><br>Signed on: "&objRS("AuthenticatedDate")
							End If
							note = note &"<br> by: "&objRS("AuthenticatedBy")&", MD"
							note = note &"<br>Professor of Medicine"
							note = note &"<br>Dialysis Unit/hypertension Clinic-Medical Director"
							note = note &"<br>Medicine/Nephrology, Box 358730"
							note = note &"<br>Seattle, WA 98195-8730"




							If len(objRS("Addendum"))>0 then
							note = note &"<p>ADDENDUM"
							note = note &"<br>"&objRS("Addendum")
							End If

							note = note &"<br>_________________________________________________________________"
							note = note &"<br><br>CC: "
							IF Request.Form("txtCCAhmad")=1  then
							note = note &"<br>Dr. Suhail Ahmad, MD"
							note = note &"<br>Professor, Director of Hypertension Clinic"
							note = note &"<br>University of Washington Medical Center"
							note = note &"<br>Nephrology/Box 358730"
							note = note &"<br>Seattle, WA 98195-8730"
							end IF

							IF Request.Form("txtCCJulia")=1  then
							note = note &"<br><br>Julia Wauters, RN2"
							note = note &"<br>Medical Specialties Clinic"
							note = note &"<br>Box 356166"
							note = note &"<br>Seattle, WA"
							End IF

							IF Request.Form("txtCCResident")=1  then
							note = note &"<br><br>"&objRS("Resident")&", MD"
							note = note &"<br>Resident, UWMC"
							note = note &"<br>Box 354760"
							note = note &"<br>Seattle, WA"
							End IF

							Do While Not objRSbis.EOF
								If Request.Form("txtCC"&objRSbis("PhysicianID"))=1 Then
								note = note &"<br><br>"&objRSbis("FName")&" "&objRSbis("LName")&", "&objRSbis("Prefixe")
								if len(objRSbis("Address1"))>0 then note = note &"<br>"&objRSbis("Address1")
								if len(objRSbis("Address2"))>0 then note = note &"<br>"&objRSbis("Address2")
								note = note &"<br>"&objRSbis("City")&", "&objRSbis("State")&" "&objRSbis("Zip")

								End If
							objRSbis.MoveNext
							Loop
							note = note & "</html>"

							objRSbis.Requery

							if not objRSbis.EOF then
								if Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi1=objRSbis("npi")
								objRSbis.MoveNext
								if not objRSbis.EOF then
									if  Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi2=objRSbis("npi")
									objRSbis.MoveNext
									if not objRSbis.EOF then
										if  Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi3=objRSbis("npi")
										objRSbis.MoveNext
										if not objRSbis.EOF then
											if  Request.Form("txtCC"&objRSbis("PhysicianID"))=1 and Len(objRSbis("npi"))>0 then npi4=objRSbis("npi")

										End If
									End If
								End If
							End If

							saveNote Mid(patno,1,8),note,"NEPHOUTPT^flex","Nephrology Clinic",objRS("VisitDate"),npi1,npi2,npi3,npi4,"",""
                            'response.write note




						objRSbis.Close
						Set objRSbis = Nothing
						Set objParmbis = Nothing
						Set objCmdbis = Nothing


End IF



' *******************************************************************************************************
' * Step1: Display the Clinic Note of Follow-up Data
' *******************************************************************************************************



					Set objCmdbis = Server.CreateObject("ADODB.command")
					Set objParmbis = Server.CreateObject("ADODB.Parameter")
					Set objRSbis = Server.CreateObject("ADODB.recordset")

					Set objCmdbis.ActiveConnection = oConn
					objCmdbis.CommandText = "qProviders"
					objCmdbis.CommandType = adCmdStoredProc

					objParmbis.Name = "ID"
					objParmbis.Type = adInteger
					objParmbis.Direction = adParamInput
					objParmbis.Value = Request.QueryString("ID")

					objCmdbis.Parameters.Append objParmbis

					Set objRSbis = objCmdbis.Execute


					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3


					%>

						<p><font face="Arial Black" color="#191995" ><%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")%></font>
						<br><font face="Arial Black" color="#191995" >Nephrology - Outpatient Record</font>
						<br><font face="Arial Black" color="#191995" >Service date: <%=objRS("VisitDate")%></font>
						<br><font face="Arial Black" color="#191995" >MAX Clinic Note authenticated by <%=objRS("AuthenticatedBy")&" on "&objRS("AuthenticatedDate")%></font>
						<hr color="#191995">
						<%If objRS("ClinicType")="Initial" then%>
						<p><font face="Arial Black">Nephrology Initial Clinic Visit</font>
						<br>Consult is
						<%If not objRS1.EOF then%>
						requested by Dr. <%=objRS1("FName")&" "& objRS1("LName")%>
							<%If Len(objRS1("Address1"))>0 then%>
								 of <%=objRS1("Address1")&", "&objRS1("City")&" "&objRS1("state")%>
								<%Else%>
								of <%=objRS1("City")&" "&objRS1("state")%>
								<%End IF%>
						for this <%=objRS("PatientAge")%>-year-old <%if objRS("Gender")="F" then response.write "female" else if objRS("Gender")="M" then response.write "male"%> for
						<%Else%>
						for this self-referred <%=objRS("PatientAge")%>-year-old <%if objRS("Gender")="F" then response.write "female" else if objRS("Gender")="M" then response.write "male"%> for
						<%end IF%>
						<%=objRS("InitialReason")%>.
						<%If Len(objRS("BPFrom"))>0 and Len(objRS("BPTo"))>0 then %>
						<br>Currently, blood pressure ranges from <%=objRS("BPFrom")%> to <%=objRS("BPTo")%>.
						<%End If%>
						<p><font face="Arial Black">History of Present Illness</font>
						<br><%=objRS("ProblemReason")%>

						<p><font face="Arial Black">Review of Systems</font>

						<%Else%>

						<p><font face="Arial Black">Nephrology Clinic Visit</font>

						<p><font face="Arial Black">Identification</font>
						<br>A <%=objRS("PatientAge")%>-year-old <%if objRS("Gender")="F" then response.write "female"%><%if objRS("Gender")="M" then response.write "male"%> returns to clinic for
						<%If len(objRS("ReturnReason"))>0 then%>
						<%=objRS("ReturnReason")%>.
						<%else%>
						renal follow-up appointment.
						<%end If%>

						<p><font face="Arial Black">Subjective</font>
						<%If Len(objRS("BPAtHome"))>0 then%>
						<br>The patient is <%=objRS("BPAtHome")%> blood pressure <%=objRS("BPFrequency")%> at home.
						<%End If
						If Len(objRS("BPFrom"))>0 and Len(objRS("BPTo"))>0 then %>
						<br>When checked blood pressure ranges from <%=objRS("BPFrom")%> to <%=objRS("BPTo")%>.
						<%End If
						If Len(objRS("BPReadings"))>0 then %>
						Most readings are <%=objRS("BPReadings")%>.
						<%End IF%>
						<br><%=objRS("ProblemReason")%>
						<p><font face="Arial Black">Review of Systems</font>
						<%End If%>

                        <%objRS1.Close
					Set objRS1 = Nothing %>

						<%If len(objRS("SkinOther"))>0 or len(objRS("Skin"))>0 then response.write "<br>The patient has "&objRS("Skin")&" skin "&objRS("SkinOther")&"."%>

						<%If objRS("Cough")="Yes" or objRS("Atelectasis")="Yes" or objRS("ShortBreath")="Yes" or objRS("Orthopnea")="Yes" or Len(objRS("Respiratory"))>0 or objRS("LossAppetite")="Yes" or objRS("Nausea")="Yes" or objRS("Vomiting")="Yes" or objRS("Diarrhea")="Yes" or objRS("Constipation")="Yes" or Len(objRS("Gastro"))>0 or objRS("Palpitations")="Yes" or objRS("ChestPain")="Yes" or objRS("Edema")="Yes" or Len(objRS("Cardiovascular"))>0 or objRS("KidneyPain")="Yes" or objRS("BLoodUrine")="Yes" or objRS("Nocturia")="Yes" or objRS("Dysuria")="Yes" or Len(objRS("Uro"))>0 or objRS("Syncope")="Yes" or objRS("AltConscious")="Yes" or objRS("Headaches")="Yes" or Len(objRS("Nervous"))>0 or objRS("MusclePain")="Yes" or objRS("Fatigue")="Yes" or objRS("MuscleCramps")="Yes" or Len(objRS("Cramps"))>0 or Len(objRS("Musculos"))>0 or objRS("SleepDisturb")="Yes" or objRS("Nightmares")="Yes" or objRS("DifficultSleep")="Yes" or objRS("SleepApnea")="Yes" or Len(objRS("Apnea"))>0 or objRS("Malaise")="Yes" or objRS("Sweating")="Yes" or objRS("Weakness")="Yes" or objRS("VisionChange")="Yes" or Len(objRS("Eyes"))>0 or Len(objRS("OtherProblem"))>0 then%>

							<br>The patient complains of:

							<%If objRS("Cough")="Yes" then response.write "cough, "%><%If objRS("Atelectasis")="Yes" then response.write "atelectasis, "%><%If objRS("ShortBreath")="Yes" then response.write "shortness of breath, "%><%If objRS("Orthopnea")="Yes" then response.write "Orthopnea, "%><%If Len(objRS("Respiratory"))>0 then response.write objRS("Respiratory")&", "%>
							<%If objRS("LossAppetite")="Yes" then response.write "loss in appetite, "%><%If objRS("Nausea")="Yes" then response.write "nausea, "%><%If objRS("Vomiting")="Yes" then response.write "vomiting, "%><%If objRS("Diarrhea")="Yes" then response.write "diarrhea, "%><%If objRS("Constipation")="Yes" then response.write "constipation, "%><%If Len(objRS("Gastro"))>0 then response.write objRS("Gastro")&", "%>
							<%If objRS("Palpitations")="Yes" then response.write "palpitations, "%><%If objRS("ChestPain")="Yes" then response.write "chest pain, "%><%If objRS("Edema")="Yes" then response.write "edema, "%><%If Len(objRS("Cardiovascular"))>0 then response.write objRS("Cardiovascular")&", "%>
							<%If objRS("KidneyPain")="Yes" then response.write "kidney pain, "%><%If objRS("BLoodUrine")="Yes" then response.write "blood in urine, "%><%If objRS("Nocturia")="Yes" then response.write "nocturia, "%><%If objRS("Dysuria")="Yes" then response.write "dysuria, "%><%If Len(objRS("Uro"))>0 then response.write objRS("Uro")&", "%>
							<%If objRS("Syncope")="Yes" then response.write "syncope, "%><%If objRS("AltConscious")="Yes" then response.write "altered consciousness, "%><%If objRS("Headaches")="Yes" then response.write "headaches, "%><%If Len(objRS("Nervous"))>0 then response.write objRS("Nervous")&", "%>
							<%If objRS("MusclePain")="Yes" then response.write "muscle pain, "%><%If objRS("Fatigue")="Yes" then response.write "fatigue, "%><%If objRS("MuscleCramps")="Yes" then response.write "muscle cramps "%><%If Len(objRS("Cramps"))>0 then response.write " in "&objRS("Cramps")&", "%><%If Len(objRS("Musculos"))>0 then response.write objRS("Musculos")&", "%>
							<%If objRS("SleepDisturb")="Yes" then response.write "sleeping disturbance, "%><%If objRS("Nightmares")="Yes" then response.write "nightmares, "%><%If objRS("DifficultSleep")="Yes" then response.write "sleep problems, "%><%If objRS("SleepApnea")="Yes" then response.write "sleep apnea, "%><%If Len(objRS("Apnea"))>0 then response.write objRS("Apnea")&", "%>
							<%If objRS("Malaise")="Yes" then response.write "malaise, "%><%If objRS("Sweating")="Yes" then response.write "sweating, "%><%If objRS("Weakness")="Yes" then response.write "weakness, "%>
							<%If objRS("VisionChange")="Yes" then response.write "change in vision, "%><%If Len(objRS("Eyes"))>0 then response.write objRS("Eyes")&". "%>
							<%if Len(objRS("OtherProblem"))>0 then response.write " "&objRS("OtherProblem")&"."%>
						<%End IF%>

						<%If len(objRS("Statement"))>0 then
									If objRS("ReviewNegative")="Yes" then%>
									<br><%=objRS("Statement")%> and remaining review of systems is negative.
									<%Else%>
									<br><%=objRS("Statement")%>.
									<%End If
								ELse
									If objRS("ReviewNegative")="Yes" then response.write"<br>Other than above, remaining review of systems is negative."
								End If


						If objRS("ClinicType")="Initial" then%>
						<p><font face="Arial Black">Past Medical History</font>
						<br><%=objRS("MedHx")%>
						<%If objRS("Hysterectomy")="Yes" then response.write"<br>Hysterectomy performed "&objRS("HysterDate")&"."%>
						<%If objRS("Oophorectomy")="Yes" then response.write"<br>Oophorectomy performed "&objRS("OophorDate")&"."%>
						<%If objRS("Salpingectomy")="Yes" then response.write"<br>Salpingectomy performed "&objRS("SalpingDate")&"."%>

						<%If len(objRS("SurgHx"))>0 then response.write "<br>"&objRS("SurgHx")%>
						<%End If%>

						<p><font face="Arial Black">Current Medications</font>
						<%Set objRS3= Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and  (StopDate is Null or StopDate>='"&objRS("VisitDate")&"') and StartDate<='"&objRS("VisitDate")&"' order by StartDate" , oConn, 1, 3%>
							<%If objRS3.EOF then
							response.Write "<br>None"

							Else%>

						<%Do While Not objRS3.EOF%>
						<br> <%=objRS3("Medication")&" "&objRS3("Dose")&" "&objRS3("Comment")%>

						<%objRS3.MoveNext

						Loop

							End If
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing

		If Request.Form("btnSubmit")="Preview Dialysis" then 					%>


						<%Set objRS3= Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From Dialysis Where PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3


						If not objRS3.EOF then

						Set objRS4 = Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabNum= '170' order by LabDate desc" , oConn, 1, 3%>

						<p><font face="Arial Black">Dialysis-Related Issues</font>

						<br><%if len(objRS3("Frequency"))>0 then response.write "The patient dialyzes "&objRS3("Frequency")&". "%>
						<%if Len(objRS3("DurationHours"))>0 then response.write "Dialysis time: "&objRS3("DurationHours")&" hours. "%>
						<%If Len(objRS3("Dialyzer"))>0 then response.write "Dialyzer: "&objRS3("Dialyzer")%>
						<%if len(objRS3("KDialysate"))>0 or Len(objRS3("CaDialysate"))>0 or Len(objRS3("HCO3Dialysate"))>0 then response.write " and dialysate "%>
						<%if Len(objRS3("KDialysate"))>0 then response.write objRS3("KDialysate")&" potassium, "%>
						<%if Len(objRS3("CaDialysate"))>0 then response.write objRS3("CaDialysate")&" calcium, "%>
						<%if Len(objRS3("HCO3Dialysate"))>0 then response.write objRS3("HCO3Dialysate")&" bicarb. "%>
						<%if len(objRS3("BloodFlowQB"))>0 then response.write "Blood flow: "&objRS3("BloodFlowQB")&" ml/min. "%>
						<%if not objRS4.EOF then response.write"Last eKt/V: "&objRS4("LabValue")&" on "&objRS4("LabDate")&". "%>

						<%'Close and dereference database objects
						objRS4.Close
						Set objRS4 = Nothing

						Set objRS4= Server.CreateObject("ADODB.Recordset")
						objRS4.Open "Select * From DialysisSession Where PatientID="&Request.QueryString("ID")&" order by BPDate desc" , oConn, 1, 3%>
						<%If not objRS4.EOF then%>
						<%if Len(objRS4("PreDialysisBP"))>0 then response.write "Pre dialysis blood pressure: "&objRS4("PreDialysisBP")%> <%if len(objRS4("PostDialysisBP"))>0 then response.write " and post dialysis blood pressure is "&objRS4("PostDialysisBP")&". "%>
						<%if len(objRS4("DryWeight"))>0 then response.write "Dry weight: "&objRS4("DryWeight")&" kilograms. "%>
                        <%if len(objRS4("PostDialysisWeight"))>0 then response.write "Post dialysis weight: "&objRS4("PostDialysisWeight")&" kilograms. "%>
                        <%if len(objRS4("VP@QB200"))>0 then response.write "Venous pressure with blood flow of 200: "&objRS4("VP@QB200")&" mmHg. " %>
                        <%End If
						'Close and dereference database objects
						objRS4.Close
						Set objRS4 = Nothing%>

                        <%If len(objRS3("TypePeritoneal"))>0 then response.write"The type of peritoneal dialysis: "&objRS3("TypePeritoneal")&". "%>
						<%If len(objRS3("TotalLperDay"))>0 then response.write "Total liters per day: "&objRS3("TotalLperDay")&". "%>
						<%if Len(objRS3("UF"))>0 then response.write"Total UF: "&objRS3("UF")&" l/day. "%>
						<%if Len(objRS3("LastInflow"))>0 then response.write"<br>The last inflow: "&objRS3("LastInflow")&". "%>
						<%if Len(objRS3("FirstOutflow"))>0 then response.write"The first outflow volume: "&objRS3("FirstOutflow")&". "%>
						<%if Len(objRS3("NumCycle"))>0 then response.write"<br>The number of cycles: "&objRS3("NumCycle")&". "%>
						<%if Len(objRS3("DwellTime"))>0 then response.write"<br>The dwell time: "&objRS3("DwellTime")&" minutes. "%>
						<%if Len(objRS3("PET"))>0 then response.write"<br>PET: "&objRS3("PET")&". "%>
						<%if Len(objRS3("PDLocation"))>0 then response.write"<br>PD Location: "&objRS3("PDLocation")&". "%><%if Len(objRS3("PDLocationOther"))>0 then response.write"<br>PD Location: "&objRS3("PDLocationOther")&". "%>
						<%if Len(objRS3("PDExitSite"))>0 then response.write"<br>Exit site: "&objRS3("PDExitSite")&". "%>
						<%if Len(objRS3("PDTunnel"))>0 then response.write"<br>Tunnel: "&objRS3("PDTunnel")&". "%>
						<%if Len(objRS3("OtherPeritoneal"))>0 then response.write"<br>Others: "&objRS3("OtherPeritoneal")&". "%>


						<%End If
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing

	End If					%>


						<%If objRS("ClinicType")="Initial" then%>

						<p><font face="Arial Black">Family History</font>
						<%If len(objRS("Daughters"))>0 then response.write "<br>Daughters: "&objRS("Daughters")%>
						<%If len(objRS("Sons"))>0 then response.write "<br>Sons: "&objRS("Sons")%>
						<%If len(objRS("Grandchildren"))>0 then response.write "<br>Grand children: "&objRS("Grandchildren")%>
						<%If len(objRS("Father"))>0 then response.write "<br>Father: "&objRS("Father")%>
						<%If len(objRS("Mother"))>0 then response.write "<br>Mother: "&objRS("Mother")%>
						<%If len(objRS("Sisters"))>0 then response.write "<br>Sisters: "&objRS("Sisters")%>
						<%If len(objRS("Brothers"))>0 then response.write "<br>Brothers: "&objRS("Brothers")%>
						<%If len(objRS("UnclesAunts"))>0 then response.write "<br>Uncles/Aunts: "&objRS("UnclesAunts")%>
						<%If len(objRS("GrandParentsMat"))>0 then response.write "<br>Grand Parents Maternal: "&objRS("GrandParentsMat")%>
						<%If len(objRS("GrandParentsPat"))>0 then response.write "<br>Grand Parents Paternal: "&objRS("GrandParentsPat")%>


						<%end If%>

						<p><font face="Arial Black">Social History</font>
						<%If len(objRS("EmployStatus"))>0 then response.write "<br>Employment/Occupation: "&objRS("EmployStatus")%>
						<%If len(objRS("Occupation"))>0 then response.write " as "&objRS("Occupation")%>
						<%If len(objRS("MaritalStatus"))>0 then response.write "<br>Marital Status: "&objRS("MaritalStatus")%>
						<% If len(objRS("HardLiquor"))>0 or len(objRS("Wine"))>0 or len(objRS("Beer"))>0 then response.write "<br>Alcohol intake: "%>
						<%If len(objRS("Wine"))>0 then response.write objRS("Wine")&" glasses of wine per "&objRS("WinePer")&". "%>
						<%If len(objRS("Beer"))>0 then response.write objRS("Beer")&" cans of beer per "&objRS("BeerPer")&". "%> <%If len(objRS("HardLiquor"))>0 then response.write objRS("HardLiquor")&" of hard liquor per "&objRS("HardLiquorPer")&". "%>
						<%If len(objRS("Tobacco"))>0 then response.write "<br>Tobacco history: "&objRS("Tobacco")&"."%>
						<%If len(objRS("Drugs"))>0 then response.write "<br>Illicit drugs: "&objRS("Drugs")&"."%>
						<%If len(objRS("Coffee"))>0 then response.write "<br>Coffee: "&objRS("Coffee")&"."%>
						<%If len(objRS("Tea"))>0 then response.write "<br>Tea: "&objRS("Tea")&"."%>
						<%If len(objRS("Juice"))>0 then response.write "<br>Juices: "&objRS("Juice")&" glasses per day."%>
						<%If len(objRS("Cola"))>0 then response.write "<br>Colas: "&objRS("Cola")&"."%>
						<%If len(objRS("Pop"))>0 then response.write "<br>Pop: "&objRS("Pop")&"."%>
						<%If len(objRS("DietSodium"))>0 then response.write "<br>Diet-sodium intake: "&objRS("DietSodium")%> <%If len(objRS("DietSodiumOther"))>0 then response.write ", "&objRS("DietSodiumOther")&"."%>
						<%If len(objRS("CannedFoods"))>0 then response.write "<br>Canned foods: "&objRS("CannedFoods")&"."%>
						<%If len(objRS("FastFoods"))>0 then response.write "<br>Fast foods: "&objRS("FastFoods")&"."%>
						<%If len(objRS("EatingOut"))>0 then response.write "<br>Eating out: "&objRS("EatingOut")&"."%>
						<%If len(objRS("PO4Intake"))>0 then response.write "<br>PO4 intake: "&objRS("PO4Intake")&"."%>
						<%If len(objRS("SaltIntake"))>0 then response.write "<br>Salt intake: "&objRS("SaltIntake")&"."%>
						<%If len(objRS("IDWG"))>0 then response.write "<br>IDWG: "&objRS("IDWG")&"."%>
						<%If len(objRS("Exercise"))>0 then response.write "<br>Exercise: "&objRS("Exercise")&"."%>


						<p><font face="Arial Black">Problem List</font>
						<br><%=objRS("ProblemList")%>

						<p><font face="Arial Black">Objective</font>
						<br>GENERAL: <%=objRS("Appearance") &" "%> <%if objRS("Gender")="F" then response.write "female "%><%if objRS("Gender")="M" then response.write "male "%>
						<%If objRS("MoodAlert")="Yes" then response.write "alert, "%>
						<%If objRS("MoodOriented")="Yes" then response.write "oriented, "%>
						<%If objRS("MoodAnxious")="Yes" then response.write "anxious, "%>
						<%If objRS("MoodConfused")="Yes" then response.write "confused, "%>
						<%If objRS("MoodAcuteDistress")="Yes" then response.write "in acute distress, "%>
						<%If objRS("MoodNoAcuteDistress")="Yes" then response.write "no acute distress, "%>

						VITAL SIGNS: <%If len(objRS("WeightLbs"))>0 or len(objRS("Weightkg"))>0 then response.write "Weight "%>
						<%If len(objRS("WeightLbs"))>0 then response.write ""&objRS("WeightLbs")&" lb. "%>
						<%If len(objRS("Weightkg"))>0 then response.write ""&objRS("WeightKg")&" kg. "%> <%If len(objRS("HeightIn"))>0 then response.write " Height "&objRS("HeightIn")&" inches."%>
						<%If Len(objRS("WeightLbs"))>0 and Len(objRS("HeightIn"))>0 then response.Write " BMI "&Round(CDbl( objRS("WeightLbs") / (objRS("HeightIn") * objRS("HeightIn") ) * 703),2)%>.
						Blood pressure <%If len(objRS("BPLArm1"))>0 then response.write "left arm "&objRS("BPLArm1")%><%If len(objRS("BPLArm2"))>0 then response.write ", "&objRS("BPLArm2")%><%If len(objRS("BPLArm3"))>0 then response.write " and "&objRS("BPLArm3")&". "%>
						<%If len(objRS("BPRArm1"))>0 then response.write "Right arm "&objRS("BPRArm1")%><%If len(objRS("BPRArm2"))>0 then response.write ", "&objRS("BPRArm2")%><%If len(objRS("BPRArm3"))>0 then response.write " and "&objRS("BPRArm3")&". "%>
						<%If len(objRS("Respiration"))>0 then response.write "Respiration "&objRS("Respiration")&". "%>
						Pulse <%If len(objRS("PulseR"))>0 then response.write "R "&objRS("PulseR")&". "%> <%If len(objRS("PulseL"))>0 then response.write "L "&objRS("PulseL")&". "%>
						HEENT:
						<%if len(objRS("Fundi"))>0 or len(objRS("FundiPickList"))>0 then response.write "Fundi "%>
						<%If objRS("FundiNotSeen")="Yes" then response.write "not seen clearly, "%>
						<%If len(objRS("FundiPickList"))>0 then response.write objRS("FundiPickList")&". "%>
						<%If len(objRS("Fundi"))>0 then response.write objRS("Fundi")&". "%>
						<%If len(objRS("GRade"))>0 then response.write "Grade "&objRS("Grade")&". "%>

						<%If len(objRS("Sclera"))>0 or len(objRS("ScleraDetail"))>0 then response.write "Sclera "&objRS("Sclera")%><%If len(objRS("ScleraDetail"))>0 then response.write ", "&objRS("ScleraDetail")&". " Else if len(objRS("Sclera"))>0 then response.write ". "%>
						<%If len(objRS("Conjunctiva"))>0 or len(objRS("ConjunctivaDetail"))>0 then response.write "Conjunctiva "&objRS("Conjunctiva")%><%If len(objRS("ConjunctivaDetail"))>0 then response.write ", "&objRS("ConjunctivaDetail")&". " Else if len(objRS("Conjunctiva"))>0 then response.write ". "%>
						<%If len(objRS("Oropharynx"))>0 or len(objRS("OropharynxDetail"))>0 then response.write "Oropharynx "&objRS("Oropharynx")%><%If len(objRS("OropharynxDetail"))>0 then response.write ", "&objRS("OropharynxDetail")&". " Else if len(objRS("Oropharynx"))>0 then response.write ". "%>
						<%If len(objRS("Neck"))>0 then response.write "Neck "&objRS("Neck")&". "%>
						<%If len(objRS("LymphNodes"))>0 then response.write "Lymphadenopathy "&objRS("LymphNodes")&". "%>
						<%If len(objRS("CarotidBruitL"))>0 or len(objRS("CarotidBruitLDetail"))>0 then response.write "Carotid bruit L "&objRS("CarotidBruitL")%>
						<%If len(objRS("CarotidBruitLDetail"))>0 then response.write ", "&objRS("CarotidBruitLDetail")&". " Else if len(objRS("CarotidBruitL"))>0 then response.write ". "%>
						<%If len(objRS("CarotidBruitR"))>0 or len(objRS("CarotidBruitRDetail"))>0 then response.write "Carotid bruit R "&objRS("CarotidBruitR")%>
						<%If len(objRS("CarotidBruitRDetail"))>0 then response.write ", "&objRS("CarotidBruitRDetail")&". " Else if len(objRS("CarotidBruitR"))>0 then response.write ". "%>
						<%If len(objRS("Thyroid"))>0 or len(objRS("ThyroidDetail"))>0 then response.write "Thyroid "&objRS("Thyroid")%><%If len(objRS("ThyroidDetail"))>0 then response.write ", "&objRS("ThyroidDetail")&". " Else if len(objRS("Thyroid"))>0 then response.write ". "%>
						<%If len(objRS("JVP"))>0 or len(objRS("JVPDetail"))>0 then response.write "JVP "&objRS("JVP")%><%If len(objRS("JVPDetail"))>0 then response.write ", "&objRS("JVPDetail")&". " Else if len(objRS("JVP"))>0 then response.write ". "%>
						CARDIAC:
							<%If len(objRS("CardiacS1"))>0 then response.write "S1 "&objRS("CardiacS1")&", "%>
							<%If len(objRS("CardiacS2"))>0 then response.write "S2 "&objRS("CardiacS1")&", "%>
							<%If objRS("CardiacRub")="Yes" then response.write "rub, "%>
							<%If objRS("CardiacGallop")="Yes" then response.write "gallop, "%>
							<%If objRS("CardiacMurmur")="Yes" then response.write "murmur, "%>
							<%If len(objRS("CardiacDetail"))>0 then response.write objRS("CardiacDetail")&". "%>
						<%If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then response.write "LUNGS: "&objRS("LungsSound")%><%If len(objRS("LungsSoundDetail"))>0 then response.write ", "&objRS("LungsSoundDetail")%>
						<%If len(objRS("Lungs"))>0 then response.write ", "&objRS("Lungs")%><%If len(objRS("LungsDetail"))>0 then response.write ", "&objRS("LungsDetail")&". " Else If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then response.write ". "%>
						<%If len(objRS("Abdomen"))>0 or len(objRS("AbdomenDetail"))>0  then response.write "ABDOMEN: "&objRS("Abdomen")%><%If len(objRS("Abdomendetail"))>0 then response.write ", "&objRS("Abdomendetail")&". " Else If len(objRS("Abdomen"))>0 then response.write ". "%>
						<%If len(objRS("Liver"))>0 or len(objRS("LiverDetail"))>0 then response.write "Liver "&objRS("Liver")%><%If len(objRS("Liverdetail"))>0 then response.write ", "&objRS("Liverdetail")&". " Else If len(objRS("Liver"))>0 then response.write ". "%>
						<%If len(objRS("Bowel"))>0 then response.write "Bowel sounds "&objRS("Bowel")%><%If len(objRS("Boweldetail"))>0 then response.write ", "&objRS("Boweldetail")&". " Else If len(objRS("Bowel"))>0 then response.write ". "%>
						<%If len(objRS("Renal"))>0 then response.write "Renal bruit "&objRS("Renal")%><%If len(objRS("Renaldetail"))>0 then response.write ", "&objRS("Renaldetail")&". " Else If len(objRS("Renal"))>0 then  response.write ". "%>
						<%If len(objRS("Neuro"))>0 or len(objRS("NeuroDetail"))>0 then response.write "NEUROLOGIC: Cranial nerves "&objRS("Neuro")%><%If len(objRS("NeuroDetail"))>0 then response.write ", "&objRS("NeuroDetail")&". " Else If len(objRS("Neuro"))>0 then  response.write ". "%>
						<%If len(objRS("Reflex"))>0 then response.write "Reflexes "&objRS("Reflex")%><%If len(objRS("Reflexdetail"))>0 then response.write ", "&objRS("Reflexdetail")&". " Else if len(objRS("Reflex"))>0 then response.write ". "%>
						<%If len(objRS("RectalDeferred"))>0 then response.write "RECTAL/PELVIC: "&objRS("RectalDeferred")&" "&objRS("RectalDetail")&". "%>
						<%If len(objRS("Extremity"))>0 or len(objRS("ExtremityDetail"))>0 then response.write "EXTREMITIES: "&objRS("Extremity")%><%If len(objRS("Extremitydetail"))>0 then response.write ", "&objRS("Extremitydetail")&". " Else If len(objRS("Extremity"))>0 then  response.write ". "%>
						<%If len(objRS("PulsePopL"))>0 or len(objRS("PulsePopR"))>0  then response.write "PULSES POPLITEAL: "%><%If len(objRS("PulsePopL"))>0 then response.write "L "&objRS("PulsePopL")&". "%><%If len(objRS("PulsePopR"))>0 then response.write "R "&objRS("PulsePopR")&". "%>
						<%If len(objRS("PulseDorsalL"))>0 or len(objRS("PulseDorsalR"))>0  then response.write "PULSES DORSALIS PEDIS: "%><%If len(objRS("PulseDorsalL"))>0 then response.write "L "&objRS("PulseDorsalL")&". "%><%If len(objRS("PulseDorsalR"))>0 then response.write "R "&objRS("PulseDorsalR")&". "%>

						<%If len(objRS("ExamOther"))>0 then response.write "OTHER: "&objRS("ExamOther")&". "%>

						<%If objRS("ClinicType")="Initial" then%>
						<p><font face="Arial Black">Review of Outside Records</font>
						<%Set objRS3= Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate<='"&objRS("VisitDate")&"' order by LabDate" , oConn, 1, 3%>
						<%If not objRS3.EOF then

							Do While Not objRS3.EOF
								iDate=objRS3("LabDate")
								jDate=objRS3("LabDate") %>
								<br>Labs: <%=iDate%>
								<%DO while iDate=jDate%>
								, <%=objRS3("LabType")&": "&objRS3("LabValue")%>
								<%objRS3.MoveNext
								If not objRS3.EOF Then
								jDate = objRS3("LabDate")
								Else
								jDate = 0
								End If
								Loop

							Loop
						End If
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
						<%End If%>



						<%If not objRS2.EOF then%>
							<p><font face="Arial Black">Laboratory Data Since <%If Len(Request.Form("LabsFrom"))>0 then response.Write Request.Form("LabsFrom") Else response.Write "Last Month"%></font>
							<%
							Do While (not objRS2.EOF)%>
								<br><i>on <%=objRS2("LabDate")&" "%></i>
								<%iDate = objRS2("LabDate")
								jDate = objRS2("LabDate")
								Do While (not objRS2.EOF) and (jDate = iDate) %>
									<%=objRS2("LabLabel")&": "%><%if ISNumeric(objRS2("LabValue")) then response.write Round(objRS2("LabValue"),2) else response.write objRS2("LabValue")%><%="; "%>


									<%objRS2.MoveNext
									If not objRS2.EOF Then
									jDate = objRS2("LabDate")
									Else
									jDate = 0
									End If
									Loop
							Loop
							objRS2.movefirst
						End IF	%>

				<%If Len(objRS("AuthenticatedBy"))>0 then%>
						<%Set objRS3= Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From HTNAdditionalStudies Where PatientID="&Request.QueryString("ID")&" and StudyDate<='"&objRS("VisitDate")&"' and Len(AuthenticatedOn)>0 order by StudyDate" , oConn, 1, 3%>
							<%If not objRS3.EOF then%>
							<p><font face="Arial Black">Tests</font>

								<%Do While Not objRS3.EOF%>
								<%if objRS3("Study")="Other specify" then %>
								<br> <%=objRS3("Other")&": "&objRS3("StudyDate")&" - "&objRS3("Findings")%>

								<%Else%>
								<br> <%=objRS3("Study")&" "&objRS3("Other")&": "&objRS3("StudyDate")&" - "&objRS3("Findings")%>
								<%end If%>
								<%objRS3.MoveNext

								Loop

							End If
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
				<%Else%>
						<%Set objRS3= Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From HTNAdditionalStudies Where PatientID="&Request.QueryString("ID")&" and StudyDate<='"&objRS("VisitDate")&"' order by StudyDate" , oConn, 1, 3%>
							<%If not objRS3.EOF then%>
								<p><font face="Arial Black">Tests</font>

								<%Do While Not objRS3.EOF%>
								<%if objRS3("Study")="Other specify" then %>
								<br> <%=objRS3("Other")&": "&objRS3("StudyDate")&" - "&objRS3("Findings")%>

								<%Else%>
								<br> <%=objRS3("Study")&" "&objRS3("Other")&": "&objRS3("StudyDate")&" - "&objRS3("Findings")%>
								<%End If%>
								<%objRS3.MoveNext

								Loop

							End If
						'Close and dereference database objects
						objRS3.Close
						Set objRS3 = Nothing%>
				<%End If%>


						<p><font face="Arial Black">Diagnosis</font>
						<%If len(objRS("PrimDx"))>0 then response.Write "<br>Primary Diagnosis: "&objRS("PrimDx")%>
						<%If len(objRS("SecDx"))>0 then response.Write "<br>Secondary Diagnosis: "&objRS("SecDx")%>
						<%If len(objRS("OtherDx"))>0 then response.Write "<br>Other Diagnosis: "&objRS("OtherDx")%>

						<p><font face="Arial Black">Assessment and Plan</font>


			<%If Request.Form("btnSubmit")="Preview Dialysis" then 	 %>
						<br />a. Access: <%=objRS("Access")&"; "&objRS("AccessManagmt")%>
						<br />b. Dialysis Dose:
						<%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '174' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3

							if not MaxRS.EOF then
							     adLabDate = MaxRS("LabDate")
							     adLabValue = MaxRS("LabValue")
							  %>

							 SpKt/V: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i>;
                             <%End If
                             MaxRS.Close

					           %>
						<%=objRS("DialysisDose")&" "&objRS("AdequacyDialysis")%>
                        <br />c. Fluid & BP Control:
                         <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					        objRS1.Open "Select top 3 * from DialysisSession Where (PatientID =" & Request.QueryString("ID")&") and BPDate<'"&objRS("VisitDate")&"' order by BPDate desc", oConn, 1, 3%>
					         Predialysis BP readings:
					         <%
						        Do While not objRS1.EOF %>
						        <%=objRS1("PreDialysisBP")%> (<i><%=objRS1("BPDate")%></i>);

						        <%
						        objRS1.MoveNext
							    Loop
							    objRS1.Close
		                        Set objRS1 = Nothing%>
                        <%=objRS("FluidBP")&" "&objRS("FluidBPManagmt")%>
                        <br>d. Bone & Mineral Metabolism:
                        <%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '10' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='CA' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  %>

							 Ca: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i><%="; "%>
                             <%End If
                             MaxRS.Close
					         MindRS.Close
					           %>
					           <%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '11' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='P' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  %>

							 P: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i><%="; "%>
                             <%End If
                             MaxRS.Close
					         MindRS.Close
					           %>
					            <%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '74' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='IPTH' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  %>

							 PTH: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i><%="; "%>
                             <%End If
                             MaxRS.Close
					         MindRS.Close
					           %>

                        <%=objRS("BoneMinMetabolism")%>


                        <br />e. Anemia:
                       <%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '94' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='HB' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  %>

							 Hgb: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i><%="; "%>
                             <%End If
                             MaxRS.Close
					         MindRS.Close
					           %>
				            <%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '54' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='FER' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  %>

							 Ferritin: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i><%="; "%>
                             <%End If
                             MaxRS.Close
					         MindRS.Close
					           %>
					           <%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '53' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='TRSATD' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  %>

							 TSAT: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i><%="; "%>
                             <%End If
                             MaxRS.Close
					         MindRS.Close
					           %>

						<%Set objRS4= Server.CreateObject("ADODB.Recordset")
								objRS4.Open "Select * From Medication Where PatientID="&Request.QueryString("ID")&" and Medication = 'Epogen' and  StartDate<='"&objRS("VisitDate")&"' order by StartDate desc" , oConn, 1, 3
                                    if not objRS4.EOF then
									response.write objRS4("Medication")&" "&objRS4("Dose")&" "&objRS4("Comment")&". "
								    End If
								objRS4.Close
								Set objRS4 = Nothing%>

						 <%=objRS("AnemiaManagmt")%>
                        <br />f. Nutrition:
                        <%MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and Labnum = '27' and LabDate < '"&objRS("VisitDate")&"' order by Labdate desc " , oConn, 1, 3
							MindRS.open "SELECT code=Trim(test_mcode),result,abn_flag,  LabDate = collect_dttm, batt_mcode_label FROM vw_lab_batt_result_mcode WHERE test_mcode ='ALB' AND collect_dttm < date('"&objRS("VisitDate")&"')  and pat_no = 'U"&Left(objRS("HospitalNum"),1)&Mid(objRS("HospitalNum"),3,2)&Mid(objRS("HospitalNum"),6,2)&Right(objRS("HospitalNum"),2)&"' order by collect_dttm desc ",conn_tatyana ,1,3

							 if not MaxRS.EOF or not MindRS.EOF then
							      If MaxRS.EOF then
							        adLabDate = MindRS("LabDate")
							        adLabValue = MindRS("result")
							      ElseIf MindRS.EOF then
							        adLabDate = MaxRS("LabDate")
							        adLabValue = MaxRS("LabValue")
							      Elseif  Datediff("d",MindRS("LabDate"),MaxRS("LabDate"))>0 then
							         adLabDate=MaxRS("LabDate")
							         adLabValue = MaxRS("LabValue")
							      Else
							        adLabDate=MindRS("LabDate")
							        adLabValue = MindRS("result")
							      End If
							  %>

							 Alb: <%if ISNumeric(adLabValue) then response.write Round(adLabValue,2) else response.write adLabValue%>
                                    (<i><%if Len(adLabDate)>11 then response.write Left(adLabDate,Len(adLabDate)-11) else response.write adLabDate%>)</i>;
                             <%End If
                             MaxRS.Close
					         MindRS.Close
					           %>

                        <%=objRS("Nutrition")%>
                        <br />g. Others: <%=objRS("OtherDialysisDx")%>


            <%end If %>

                        <%If objRS("ClinicType")="Initial" then%>
						    <%if objRS("WeightLoss") or objRS("DietChange") or objRS("AlcoholLimit") or objRS("CaffeineLimit") or objRS("SmokingStop") or objRS("RelaxTech") then%>
						    <br />Long discussion regarding:
						    <%if objRS("WeightLoss") or objRS("DietChange") or objRS("AlcoholLimit") or objRS("CaffeineLimit") or objRS("SmokingStop") or objRS("RelaxTech") then response.write "Lifestyle modifications including "%>
						    <%if objRS("WeightLoss") then response.write "weight reduction, "%>
						    <%if objRS("DietChange") then response.write "dietary changes to "&objRS("DietChangeDetail")&", "%>
						    <%if objRS("AlcoholLimit") then response.write "moderation of alcohol intake, "%>
						    <%if objRS("CaffeineLimit") then response.write "moderation of caffeine intake, "%>
						    <%if objRS("SmokingStop") then response.write "cessation of smoking, "%>
						    <%if objRS("RelaxTech") then response.write "self relaxation techniques, "%>
						    <%end If %>

						    <%if objRS("AldReninLab") or  objRS("RenalLab") or objRS("CBCLab") or objRS("PTHLab") or objRS("LipidLab") or objRS("UricAcidLab") or objRS("SerumGlucLab") or objRS("HbA1cLab") or len(objRS("BloodWorkLab"))>0 then%>
						    <br />Blood work recommanded:
						     <%if objRS("AldReninLab") then response.write "Aldosterone Renin Ratio, "%>
						      <%if objRS("RenalLab") then response.write "Renal Panel, "%>
						       <%if objRS("CBCLab") then response.write "CBC, "%>
						        <%if objRS("PTHLab") then response.write "PTH Level, "%>
						         <%if objRS("LipidLab") then response.write "Lipid Profile, "%>
						          <%if objRS("UricAcidLab") then response.write "Uric Acid, "%>
						           <%if objRS("SerumGlucLab") then response.write "Serum Glucose, "%>
						            <%if objRS("HbA1cLab") then response.write "HbA1c, "%>
						            <%if len(objRS("BloodWorkLab"))>0  then response.write objRS("BloodWorkLab")%>
						    <%end if %>
						    <%if objRS("UrineLab") or  objRS("ProteinLab") or objRS("CrClearLab") or objRS("CatecholLab") or objRS("VMALab") or objRS("UACRLab") or objRS("StoneFormLab") then%>
						    <br />Urine work recommanded:
						     <%if objRS("UrineLab") then response.write "Urine Analysis, "%>
						      <%if objRS("ProteinLab") then response.write "24h Protein, "%>
						       <%if objRS("CrClearLab") then response.write "Cr Clearance, "%>
						        <%if objRS("CatecholLab") then response.write "Catecholamines, "%>
						         <%if objRS("VMALab") then response.write "VMA, "%>
						         <%if objRS("UACRLab") then response.write "UACR, "%>
						          <%if objRS("StoneFormLab") then response.write "Stone Formers Panel, "%>
						    <%end if %>
						    <%if objRS("NorcholScan") or  objRS("MRIScan") or objRS("CTScan") or objRS("USscan") or objRS("EKG") or objRS("Monitor24hBP") or objRS("Bioz") or objRS("UltraCom") or  objRS("ArtCompliance") or len(objRS("Scan"))>0 then%>
						    <br />Scans recommanded:
						     <%if objRS("NorcholScan") then response.write "Norcholesterol, "%>
						      <%if objRS("MRIScan") then response.write "MRI, "%>
						       <%if objRS("CTScan") then response.write "CT, "%>
						        <%if objRS("USscan") then response.write "Ultra Sound, "%>
						         <%if objRS("EKG") then response.write "EKG, "%>
						          <%if objRS("Monitor24hBP") then response.write "24hour Blood Pressure Monitoring, "%>
						           <%if objRS("BioZ") then response.write "Bio-Z, "%>
						            <%if objRS("UltraCom") then response.write "Ultra-Com, "%>
						             <%if objRS("ArtCompliance") then response.write "Arterial Compliance, "%>
						            <%if len(objRS("Scan"))>0  then response.write objRS("Scan")%>
						    <%end if %>
						     <%if  objRS("NurseTeaching") or objRS("PharmConsult") or objRS("DietaryConsult") or objRS("SWConsult") or objRS("RelaxConsult") then%>
						    <br />Team Consult recommanded:
						     <%if objRS("NurseTeaching") then response.write "Nurse teaching, "%>
						      <%if objRS("PharmConsult") then response.write "Pharmacy Consult, "%>
						       <%if objRS("DietaryConsult") then response.write "Dietary Consult, "%>
						        <%if objRS("SWConsult") then response.write "Social Work Consult, "%>
						         <%if objRS("RelaxConsult") then response.write "Relaxation-Yoga Consult, "%>
						    <%end if %>
						<%end if %>

                        <br><%=objRS("AssessPlan")%>


						<%If len(objRS("ResidentCosign"))>0 then%>
						<p><font face="Arial Black">Attending Statement</font>
						<br>I saw the patient with Dr. <%=objRS("ResidentCosign")%> and I agree with the findings and plan as documented in this note.
						<br><br>Date of Service: <%=objRS("VisitDate")%>
						<%End IF%>

						<p><font face="Arial Black">Signature Line</font>
						<%If len(objRS("ResidentCosign"))>0 then%>
						<br><%=objRS("ResidentCosign")%>, MD
						<br>Resident, UWMC
						<br>Box 354760
						<br>Seattle, WA
						<%End If%>
						<%If len(objRS("ResidentCosign"))>0 then%>
						<br><br>Co-Signed on: <%=objRS("AuthenticatedDate")%>
						<%Else%>
						<br><br>Signed on: <%=objRS("AuthenticatedDate")%>
						<%End If%>
						<br>by: <%=objRS("AuthenticatedBy")%>, MD
						<br>Professor of Medicine
						<br>Dialysis Unit/Hypertension Clinic-Medical Director
						<br>Medicine/Nephrology, Box 358730
						<br>Seattle, WA 98195-8730




						<%If len(objRS("Addendum"))>0 then %>
						<p><font face="Arial Black">Addendum</font>
						<br><%=objRS("Addendum")%>
						<%End If%>

						<br>_________________________________________________________________
						<br>
						<br>CC:
						<%IF Request.Form("txtCCAhmad")=1  then%>
						<br>Dr. Suhail Ahmad, MD
						<br>Professor, Director of Hypertension Clinic
						<br>University of Washington Medical Center
						<br>Nephrology/Box 358730
						<br>Seattle, WA 98195-8730
						<%End IF%>

						<%IF Request.Form("txtCCJulia")=1  then%>
						<br><br>Julia Wauters, RN2
						<br>Medical Specialties Clinic
						<br>Box 356166
						<br>Seattle, WA
						<%End IF%>

						<%IF Request.Form("txtCCResident")=1  then%>
						<br><br><%=objRS("Resident")%>, MD
						<br>Resident, UWMC
						<br>Box 354760
						<br>Seattle, WA
						<%End IF%>

						<%Do While Not objRSbis.EOF
						If Request.Form("txtCC"&objRSbis("PhysicianID"))=1 Then%>
						<br><br><%=objRSbis("FName")&" "&objRSbis("LName")&", "&objRSbis("Prefixe")%>
						<%if len(objRSbis("Address1"))>0 then response.write"<br>"&objRSbis("Address1")%>
						<%if len(objRSbis("Address2"))>0 then response.write"<br>"&objRSbis("Address2")%>
						<br><%=objRSbis("City")&", "&objRSbis("State")&" "&objRSbis("Zip")%>

						<%	End If
						objRSbis.MoveNext
						Loop%>

						</p>






				<%	'Close and dereference database objects
					 set MaxRS = Nothing
					set MindRS = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd = Nothing

					objRSbis.Close
					Set objRSbis = Nothing
					Set objParmbis = Nothing
					Set objCmdbis = Nothing

					UserRS.Close
					Set UserRS=Nothing

                    objRS2.Close
					Set objRS2 = Nothing




					conn_tatyana.Close
					Set conn_tatyana = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>