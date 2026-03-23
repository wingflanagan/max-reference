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
					Dim objRS2
					Dim MaxRS
					Dim MindRS
					Dim sql
					Dim MyMail
					Dim MindRS1
					Dim adVarChar
					Dim objRS3
					Dim MRN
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
					Dim conn_mind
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
					Dim result
					Dim LabFirstDate
					Dim LabLastDate
					Dim LinesCount
				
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
					Dim UserRS
					Dim addBlank

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")


					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.qHCVClinic Where (VisitID =" & Request.QueryString("VID")&") ", oConn, 1, 3

					patno = "U" & Replace(objRS("HospitalNum"),"-","")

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

					Set UserRS = Server.CreateObject("ADODB.recordset")
					UserRS.Open "SELECT * FROM Employees WHERE (EmployeeLogin = '" &Session("user_id")& "') ", oConn, 1, 3

                    Dim TheUser
                    TheUser = UserRS("EmployFName")

					'Labs to insert in Note


					    Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    LabFirstDate = DateAdd("d",-1,objRS("VisitDate"))
					    LabLastDate = DateAdd("d",1,objRS("VisitDate"))
					    adVarChar = 200
					    adInteger = 3
					    adDate = 7
					    Set objRS1 = Server.CreateObject("ADODB.Recordset")
					    objRS1.Fields.Append "PatientID", adInteger, 20
					    objRS1.Fields.Append "LabValue", adVarChar, 2000
					    objRS1.Fields.Append "LabLabel", adVarChar, 2000
					    objRS1.Fields.Append "LabDate", adDate, 50
					    objRS1.Fields.Append "LabFlag", adVarChar, 20
					    objRS1.Open

					    MRN = "U" & Replace(objRS("HospitalNum"),"-","")

					    ' get mind labs
					sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.abn_flag,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND i2.id = b.pat_no" & _
            		" AND m.mcode in ('NA','K','CL','CO2','CA','P','MG','CRE','BUN','GLU','WBC','HB','HCT','PLT','PROPAT','PROINR','PTTPAT','BIL','AST','ALT','ALK','GGT','ALB','BILD','VITDT','RVITDO','FER','TRSF','FE','TIBCD','TRSATD','SIROL','CSA','CSPR','TACRO','FK506','MPA')" & _
		       		" AND b.collect_dttm between '" & LabFirstDate & "' and '" & LabLastDate& "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq"

                	    Set MindRS = conn_mind.Execute(sql)

					    ' loop through MindRS adding each record to objRS1
					  Do While Not MindRS.EOF
					   result = ""
					   If MindRS("result") > -1 Then
					     result = Cstr(Round(MindRS("result"),2)) & " " & MindRS("abn_flag")
					     If Len(MindRS("result_txt")) > 0 Then
					       result = result & "<br>" & MindRS("result_txt")
					     End If
					   ElseIf Len(MindRS("result_txt")) > 0 Then
					     result = MindRS("result_txt")
					     If IsNumeric(result) Then
					       result = Round(result,2)
					     End If
					   End If
					   If Len(result) > 0 Then
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update

						End If
						IF MindRS("code")="CL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GLU" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="WBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PROINR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PTTPAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BIL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BILD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="AST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALK" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GGT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSF" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TIBCD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="SIROL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CSPR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TACRO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FK506" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MPA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabLabel") = MindRS("code")
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

					   End If
					   MindRS.MoveNext
					  Loop
					  MindRS.Close
					  Set MindRS = Nothing




						set MaxRS = Server.CreateObject("ADODB.Recordset")
						MaxRS.Open "Select * From qLabValues Where PatientID="&Request.QueryString("ID")&" and LabDate between '"&LabFirstDate&"' and '"&LabLastDate&"'  " , oConn, 1, 3


					'Loop through the recordset objRS adding each record to the objRS1
					Do While Not MaxRS.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	  objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 objRS1("LabValue") = MaxRS("LabValue")
        			      	 objRS1("LabFlag") = ""
						objRS1("LabLabel") = MaxRS("test_mcode")
						objRS1("LabDate") = MaxRS("LabDate")

						objRS1.Update

					MaxRS.MoveNext
					Loop
					MaxRS.Close
					Set MaxRS = Nothing

			objRS1.Sort = "LabDate asc"


' *******************************************************************************************************
' * Step0: if save was hit from note.asp page
' *******************************************************************************************************

If Request.Form("btnSubmit") = "SEND" Then

				'Set required variables
				adCmdText = 1

				'Start building the SQL string to update insurance table
					strSQL = "UPDATE max_adm.HCVClinic SET "

					'Add the value to the SQL string
					strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
					strSQL = strSQL & ", AuthenticatedBy = '"& Cstr(UserRS("EmployeeLogin"))&"'"
					strSQL = strSQL & ", AuthenticatedDate = '"&Date &" "&Time&"'"
					strSQL = strSQL & ", Status = 'Note Created'"


					'Set the Where clause
					strSQL = strSQL & " Where (VisitID =" &Request.QueryString("VID")&") "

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


							if not objRSbis.EOF then
								if Len(objRSbis("npi"))>0 then npi1=objRSbis("npi")
								objRSbis.MoveNext
								if not objRSbis.EOF then
									if  Len(objRSbis("npi"))>0 then npi2=objRSbis("npi")
									objRSbis.MoveNext
									if not objRSbis.EOF then
										if   Len(objRSbis("npi"))>0 then npi3=objRSbis("npi")
										objRSbis.MoveNext
										if not objRSbis.EOF then
											if   Len(objRSbis("npi"))>0 then npi4=objRSbis("npi")

										End If
									End If
								End If
							End If

					saveNote Mid(patno,1,8),request.form("txtNote"),"HEPOUTPT^flex","3-Hepatology",objRS("VisitDate"),npi1,npi2,npi3,npi4,"",""
					response.write 	request.form("txtNote")

	 Else%>
				<form action="clinicNote.asp?ID=<%=Request.QueryString("ID")%>&VID=<%=objRS("VisitID")%>" method=post name=frmDisplay ID="Form1">
		        <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>

		        <input type=submit name=btnSubmit value="SEND" >

                <br><br>



	<%




					Set objRS2 = Server.CreateObject("ADODB.Recordset")
					objRS2.Open "Select * From qPhysicians Where PatientID="&Request.QueryString("ID")&" and Referring=1 " , oConn, 1, 3



							note = "<html>"
							note = note & objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &" U"&objRS("HospitalNum")
							note = note & "<br>Age: "&Left(objRS("PatientAge"),2)&", Gender: "&objRS("Gender")
							note = note & "<br>Hepatology/Hepatitis - Outpt Record"
							note = note & "<br>Service Date: "&objRS("VisitDate")
							note = note & "<br>MAX Clinic Note authenticated by "&UserRS("EmployFName")&" "&UserRS("EmployFName")&", "&UserRS("Prefixe")&" on "&Date&" "&Time


							note = note &"<p>HEPATOLOGY CLINIC NOTE"

							If Len(objRS("Identification"))>0 then
							note = note &"<p>IDENTIFICATION"
							note = note &"<br>"&Replace(objRS("Identification"),vbCrLf,"<BR>")
							End If

                            If Len(objRS("History"))>0 then
							note = note &"<p>INTERVAL HISTORY"
							note = note &"<br>"&Replace(objRS("History"),vbCrLf,"<BR>")
							End If

							If Len(objRS("Allergies"))>0 then
							note = note &"<p>ALLERGIES"
							note = note &"<br>"&Replace(objRS("Allergies"),vbCrLf,"<BR>")
							End If

							If Len(objRS("Medications"))>0 then
							note = note &"<p>CURRENT MEDICATIONS"
							note = note &"<br>"&Replace(objRS("Medications"),vbCrLf,"<BR>")
							End If

                            If len(objRS("WeightLbs"))>0 then
							note = note &"<p>PHYSICAL EXAMINATION"
							note = note &"<br>VITAL SIGNS: "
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
							If len(objRS("Respiration"))>0 then note = note &" Respiration "&objRS("Respiration")&". "
							If len(objRS("PulseR"))>0 or len(objRS("PulseL"))>0 then
							note = note &"Pulse "
							If len(objRS("PulseR"))>0 then note = note &"R "&objRS("PulseR")&". "
							If len(objRS("PulseL"))>0 then note = note &"L "&objRS("PulseL")&". "
							End If
							note = note &"<br>GENERAL: "&objRS("Appearance") &" "
							if objRS("Gender")="F" then note = note &"female "
							if objRS("Gender")="M" then note = note &"male "
							If objRS("MoodAlert")="Yes" then note = note &"alert, "
							If objRS("MoodOriented")="Yes" then note = note &"oriented, "
							If objRS("MoodAnxious")="Yes" then note = note &"anxious, "
							If objRS("MoodConfused")="Yes" then note = note &"confused, "
							If objRS("MoodAcuteDistress")="Yes" then note = note &"in acute distress, "
							If objRS("MoodNoAcuteDistress")="Yes" then note = note &"no acute distress, "
							note = note &"<br>HEENT: "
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
							note = note &"<br>CARDIAC: "
							If len(objRS("CardiacS1"))>0 then note = note &"S1 "&objRS("CardiacS1")&", "
							If len(objRS("CardiacS2"))>0 then note = note &"S2 "&objRS("CardiacS1")&", "
							If objRS("CardiacRub")="Yes" then note = note &"rub, "
							If objRS("CardiacGallop")="Yes" then note = note &"gallop, "
							If objRS("CardiacMurmur")="Yes" then note = note &"murmur, "
							If len(objRS("CardiacDetail"))>0 then note = note &objRS("CardiacDetail")&". "
							If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then note = note &"<br>LUNGS: "&objRS("LungsSound")
							If len(objRS("LungsSoundDetail"))>0 then note = note &", "&objRS("LungsSoundDetail")
							If len(objRS("Lungs"))>0 then note = note &", "&objRS("Lungs")
							If len(objRS("LungsDetail"))>0 then note = note &", "&objRS("LungsDetail")&". " Else If len(objRS("LungsSound"))>0 or len(objRS("LungsSoundDetail"))>0 then note = note &". "
							If len(objRS("Abdomen"))>0 or len(objRS("AbdomenDetail"))>0  then note = note &"<br>ABDOMEN: "&objRS("Abdomen")
							If len(objRS("Abdomendetail"))>0 then note = note &", "&objRS("Abdomendetail")&". " Else If len(objRS("Abdomen"))>0 then note = note &". "
							If len(objRS("Liver"))>0 or len(objRS("LiverDetail"))>0 then note = note &"Liver "&objRS("Liver")
							If len(objRS("Liverdetail"))>0 then note = note &", "&objRS("Liverdetail")&". " Else If len(objRS("Liver"))>0 then note = note &". "
							If len(objRS("Bowel"))>0 then note = note &"Bowel sounds "&objRS("Bowel")
							If len(objRS("Boweldetail"))>0 then note = note &", "&objRS("Boweldetail")&". " Else If len(objRS("Bowel"))>0 then note = note &". "
							If len(objRS("Renal"))>0 then note = note &"Renal bruit "&objRS("Renal")
							If len(objRS("Renaldetail"))>0 then note = note &", "&objRS("Renaldetail")&". " Else If len(objRS("Renal"))>0 then  note = note &". "
							If len(objRS("Neuro"))>0 or len(objRS("NeuroDetail"))>0 then note = note &"<br>NEUROLOGIC: Cranial nerves "&objRS("Neuro")
							If len(objRS("NeuroDetail"))>0 then note = note &", "&objRS("NeuroDetail")&". " Else If len(objRS("Neuro"))>0 then  note = note &". "
							If len(objRS("Reflex"))>0 then note = note &"Reflexes "&objRS("Reflex")
							If len(objRS("Reflexdetail"))>0 then note = note &", "&objRS("Reflexdetail")&". " Else if len(objRS("Reflex"))>0 then note = note &". "
							If len(objRS("Extremity"))>0 or len(objRS("ExtremityDetail"))>0 then note = note &"<br>EXTREMITIES: "&objRS("Extremity")
							If len(objRS("Extremitydetail"))>0 then note = note &", "&objRS("Extremitydetail")&". " Else If len(objRS("Extremity"))>0 then  note = note &". "
							If len(objRS("Skin"))>0 or Len(objRS("SKinDetail"))>0 then note = note &"<br>SKIN: "&objRS("Skin")&" "&objRS("SKinDetail")&". "

							End If

                            If Len(objRS("TreatPlan"))>0 then
							note = note &"<p>DIAGNOSTIC STUDIES"
							note = note &"<br>"&Replace(objRS("TreatPlan"),vbCrLf,"<BR>")
							End If

						if not objRS1.EOF then
							note = note &"<p>LABORATORY DATA (last 24 hours labs) "

						Do While (not objRS1.EOF)
							note = note &"<br><i>on "&objRS1("LabDate")&"</i> "
							iDate = objRS1("LabDate")
							jDate = objRS1("LabDate")
							Do While (not objRS1.EOF) and (jDate = iDate)
							note = note &objRS1("LabLabel")&":"
							if ISNumeric(objRS1("LabValue")) then
							note = note &Round(objRS1("LabValue"),2)&"; "
							else
							note = note &objRS1("LabValue")&"; "
							End If


							objRS1.MoveNext
							If not objRS1.EOF Then
							jDate = objRS1("LabDate")
							Else
							jDate = 0
							End If
							Loop
						Loop

						objRS1.MoveFirst
						End IF


							If Len(objRS("AssessPlan"))>0 then
							note = note &"<p>ASSESSMENT AND PLAN"
							note = note &"<br>"&Replace(objRS("AssessPlan"),vbCrLf,"<BR>")
							End If

							If Len(objRS("OtherIssues"))>0 then
							note = note &"<p>OTHER ISSUE"
							note = note &"<br>"&Replace(objRS("OtherIssues"),vbCrLf,"<BR>")
							End If


							note = note &"<p>SIGNATURE LINE"
							note = note &"<br>_________________________________________________________________"


							note = note &"<br><br>Signed on: "&Date&" "&Time

							note = note &"<br> by: "&UserRS("EmployFName")&" "&UserRS("EmployFName")&", "&UserRS("Prefixe")
							note = note &"<br>UWMC Hepatology Service"
							note = note &"<br>Box 356174"



                            note = note &"<br><br>CC:"
							Do While Not objRSbis.EOF

								note = note &"<br><br>"&objRSbis("FName")&" "&objRSbis("LName")&", "&objRSbis("Prefixe")
								if len(objRSbis("Address1"))>0 then note = note &"<br>"&objRSbis("Address1")
								if len(objRSbis("Address2"))>0 then note = note &"<br>"&objRSbis("Address2")
								note = note &"<br>"&objRSbis("City")&", "&objRSbis("State")&" "&objRSbis("Zip")

							objRSbis.MoveNext
							Loop
							note = note & "</html>"


							response.write note%>

							 <input type=hidden name="txtNote" value="<%=note%>" ></form>

  <%      'Close and dereference database objects
					objRS2.Close
					Set objRS2 = Nothing
  End If
					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing

					objRSbis.Close
					Set objRSbis = Nothing
					Set objParmbis = Nothing
					Set objCmdbis = Nothing

					UserRS.Close
					Set UserRS=Nothing

                    conn_mind.Close
	            	Set conn_mind = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>