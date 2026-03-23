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
					Dim objRS2
					Dim objRS1
					Dim objRS1bis
					Dim objRS1ter
					Dim objRS3
					Dim objRS4
					Dim iDate
					Dim jDate
					Dim CalculCr
					Dim CalculBil
					Dim CalculINR
					Dim kdate
					Dim objCmd3
					Dim objCmd2
					Dim strSQL3
					Dim strSQL5
					Dim previousValue
					Dim objCmd1
					Dim oConn
					Dim iblank
					Dim sqltextA
					Dim oRSB
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
					Dim strValues
					Dim strSQL
					Dim istep
					Dim jstep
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
					Dim FSO
					Dim file
					Dim iAdd
					Dim conn_mind
					Dim MindRS
					Dim MindRS1
					Dim maxdate
					Dim maxOrigin
					Dim tatyana
					Dim adVarChar
					Dim adDate


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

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

					Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select TxDate From Transplants Where PatientID="&Request.QueryString("ID")&" order by TxDate Desc" , oConn, 1, 3
					If not objRS.EOF then
						Dim DateOfTx
						DateOfTx = objRS("TxDate")
					End If
					objRS.Close
					Set objRS = Nothing



					Set FSO = CreateObject("Scripting.FileSystemObject")
					Set conn_mind = Server.CreateObject("ADODB.Connection")

					conn_mind.Open Session("conn_mind")


					%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="35%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="25%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")&" "&DateOfTx%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
						<%
	'to determine the greater lab date within the Mind table and the LabValue table

		maxdate= date()
		Set objRS1 = Server.CreateObject("ADODB.Recordset")
		adVarChar = 200
					adInteger = 3
					adDate = 7

					'Our PatientID field
       					 objRS1.Fields.Append "PatientID", adInteger, 20

					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adInteger, 15

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Our EntryBy field
        				objRS1.Fields.Append "EntryBy", adVarChar, 50


					'Open the recordset
					objRS1.Open

		For iAdd=1 to 10

		maxOrigin= "None"

		Set MindRS1 = conn_mind.Execute("SELECT max(vw_lab_batt_result_mcode.collect_dttm) as maxcollectdate FROM vw_lab_batt_result_mcode WHERE collect_dttm < date('"&maxdate&"') and test_mcode IN ('K','NA','CL','CO2','GLU','BUN','CRE','AYT','CA','P','MG','WBC','HCT','HB','MCV','PLT','BIL','AST','ALT','ALK','GGT','ALB','TP','RHAT','LPASE','HDL','LDL','SIROL','CSA','CSPR', 'FK506', 'TACRO','MPA',  'CMVQNR', 'UBKQNR', 'BKVQNR', 'RLEFM','IMMFCN',  'TNEUT', 'ATPLVL', 'IUAB','HBVQNR','HCQNR', 'HBAG', 'HEAB','HEAG', 'HBVPQR','NUMPC','LEFLUR', 'VANDOS','VANCOM', 'HSCRP','AMIDOS','AMIKAC','ESR','TOBDOS','TOBRAM','GENDOS','GENTAM' ) and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where (LabNum between 1 and 159) and LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" " , oConn, 1, 3
		If not ISNULL(objRS4("maxlabdate")) and not ISNULL(MindRS1("maxcollectdate") ) then
			If MindRS1("maxcollectdate") > objRS4("maxlabdate") then
			maxdate = MindRS1("maxcollectdate")
			maxOrigin = "Mind"
			Else
			maxdate = objRS4("maxlabdate")
			maxOrigin = "LabValue"
			End IF
		elseif not ISNULL(objRS4("maxlabdate")) then
		maxdate = objRS4("maxlabdate")
		maxOrigin = "LabValue"
		Elseif not ISNULL(MindRS1("maxcollectdate") ) then
		maxdate =MindRS1("maxcollectdate")
		maxOrigin = "Mind"
		End If
		objRS4.close
		Set objRS4 = Nothing
		MindRS1.close
		Set MindRS1 = Nothing

		if maxOrigin = "None" then

		Elseif maxOrigin = "LabValue" then
				set objRS = Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and (LabDate = '"&maxdate&"') and LabNum between 1 and 159 order by LabDate Asc, LabNum Asc" , oConn, 1, 3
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
						If Len(objRS("EntryBy"))>0 then
							objRS1("EntryBy") = objRS("EntryBy")
						End IF
        					objRS1.Update

					objRS.MoveNext
					Loop

					objRS.Close
					Set objRS = Nothing

		Elseif maxOrigin = "Mind" then


					Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result, collect_dttm FROM vw_lab_batt_result_mcode WHERE collect_dttm = date('"&maxdate&"')  and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
					Set MindRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode IN ('IUAB','HBVQNR','HCQNR','HBVPQR','HBAG','HEAB', 'HEAG','UBKQNR','BKVQNR','CSA','CMVQNR', 'VANDOS','AMIDOS','TOBDOS','GENDOS') And lab_batt.collect_dttm = date('"&maxdate&"') and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")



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
						IF MindRS1("code")="VANDOS" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 150
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="AMIDOS" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 153
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="TOBDOS" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 156
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="GENDOS" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabNum") = 158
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
						IF MindRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 94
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

						IF MindRS("code")="LPASE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 33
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


						IF MindRS("code")="TNEUT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 49
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 113
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HBVQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 110
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HCQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 148
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 109
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="NUMPC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 115
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="VANCOM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 151
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HSCRP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 152
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ESR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 155
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TOBDOS" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 156
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TOBRAM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 157
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GENDOS" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 158
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GENTAM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 159
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="AMIKAC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabNum") = 154
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

					End If
					MindRS.MoveNext
					Loop
					MindRS.Close
					Set MindRS = Nothing

					MindRS1.Close
					Set MindRS1 = Nothing

	End IF

	Next

If not objRS1.EOF  then
		objRS1.Sort = "LabDate Desc, LabNum Asc"

				objRS1.MoveFirst
				jDate = 0
				iDate = objRS1("LabDate")%>
				<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hgb</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 94
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<94 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=94 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>94 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=94 and previousValue<>94 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>94 and previousValue<94 then%>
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
							<td align="left"><font face="Arial Black">Markers</font></td>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CRP</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 152
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<152 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=152 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>152 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=152 and previousValue<>152 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>152 and previousValue<152 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">ESR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 155
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<155 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=155 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>155 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=155 and previousValue<>155 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>155 and previousValue<155 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="left"><font face="Arial Black">Antibiotics</font></td>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vancomycin P/T/R</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 150
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<150 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=150 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>150 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=150 and previousValue<>150 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>150 and previousValue<150 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vancomycin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 151
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<151 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=151 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>151 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=151 and previousValue<>151 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>151 and previousValue<151 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Amikacin P/T/R</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 153
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<153 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=153 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>153 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=153 and previousValue<>153 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>153 and previousValue<153 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Amikacin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 154
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<154 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=154 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>154 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=154 and previousValue<>154 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>154 and previousValue<154 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Tobramycin P/T/R</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 156
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<156 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=156 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>156 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=156 and previousValue<>156 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>156 and previousValue<156 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Tobramycin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 157
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<157 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=157 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>157 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=157 and previousValue<>157 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>157 and previousValue<157 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Gentamicin P/T/R</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 158
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<158 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=158 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>158 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=158 and previousValue<>158 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>158 and previousValue<158 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Gentamicin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 159
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<159 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=159 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>159 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=159 and previousValue<>159 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>159 and previousValue<159 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="left"><font face="Arial Black">Virology</font></td>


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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">CMV Pos Cells/Slide</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 115
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<115 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=115 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>115 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=115 and previousValue<>115 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>115 and previousValue<115 then%>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HBVsAb Titer</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 109
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<109 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=109 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>109 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=109 and previousValue<>109 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>109 and previousValue<109 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HBV PCR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 113
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<113 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=113 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>113 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=113 and previousValue<>113 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>113 and previousValue<113 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HBV DNA</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 110
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<110 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=110 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>110 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=110 and previousValue<>110 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>110 and previousValue<110 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HBVsAg</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 60
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<60 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=60 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>60 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=60 and previousValue<>60 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>60 and previousValue<60 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HBVeAb</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 111
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<111 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=111 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>111 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=111 and previousValue<>111 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>111 and previousValue<111 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HBVeAg</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 112
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<112 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=112 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>112 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=112 and previousValue<>112 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>112 and previousValue<112 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HCV PCR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 148
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<148 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=148 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>148 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=148 and previousValue<>148 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>148 and previousValue<148 then%>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">MMF level</font></td>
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
						<%Set objRS3=Server.CreateObject("ADODB.recordset")
						Set objRS3 = oConn.Execute("SELECT * FROM qNurseEmail WHERE PatientID="&Request.QueryString("ID")&" and EmployeeLogin = '" &Session("user_id")& "'")
						%>
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Entered by</font></td>
							<%objRS1.MoveFirst
								jDate = 0
								iDate = objRS1("LabDate")
								Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("EntryBy")%>

								</font></td>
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
				</table>

				<%objRS3.Close
					Set objRS3 = Nothing%>

				<font face="Arial Black">Other Lab Result</font>

					<Table border=1 cellpadding="0" cellspacing="0" width="60%" ID="Table2">
						<tr>
							<td width="15%" bgcolor="#dbdbdb"><font size="-2">Date</font></td>
							<td width="9%"></td>
							<td align="center" width="15%" bgcolor="#dbdbdb"><font size="-2">Type</font></td>
							<td align="center" width="15%" bgcolor="#dbdbdb"><font size="-2">Result</font></td>
							<td align="center" width="24%" bgcolor="#dbdbdb"><font size="-2">Comments</font></td>
							<td align="center" width="22%" bgcolor="#dbdbdb"><font size="-2">Entered by</font></td>
						</tr>
					<% Set objRS3 = Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select * From LabValueOther Where PatientID="&Request.QueryString("ID")&" order by LabDate desc" , oConn, 1, 3%>

						<%Do While not objRS3.EOF%>
							<tr>
								<td><font size="-2"><%=objRS3("LabDate")%></font></td>
								<td align="center"><font size="-2">&nbsp;</font></td>
								<td align="center"><font size="-2"><%=objRS3("Type")%>&nbsp;</font></td>
								<td align="center"><font size="-2"><%=objRS3("Result")%>&nbsp;</font></td>
								<td align="center"><font size="-2"><%=objRS3("Comments")%>&nbsp;</font></td>
								<td align="center"><font size="-2"><%=objRS3("EntryBy")%>&nbsp;</font></td>
							</tr>
						<%objRS3.MoveNext
						Loop
					objRS3.Close
					Set objRS3 = Nothing
					%>
					</table>

					<br>

			<%End IF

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
					'FSO.Close
					Set FSO = Nothing
			%>
					</p>

	</body>

</html>
