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
					Dim MindRS1
					Dim maxdate
					Dim maxOrigin
					Dim iAdd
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
					Dim conn_mind
					Dim MindRS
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
        			
        			'Our red flag field
        				objRS1.Fields.Append "LabFlag", adVarChar, 20	

					'Open the recordset
					objRS1.Open
					
		For iAdd=1 to 10 
		
		maxOrigin= "None"
		
		Set MindRS1 = conn_mind.Execute("SELECT max(vw_lab_batt_result_mcode.collect_dttm) as maxcollectdate FROM vw_lab_batt_result_mcode WHERE collect_dttm < '"&maxdate&"' and test_mcode IN ('UCLA','USPG','UTPQL','UKET','UOCULT','UCOL','UPH','UGLUQ','UBILQL','UMICCM','UNIT','UWEST','UURBIL','UMACCM','UWBC','URBC','UBACT','USQEP','URTEPI','UHYALC' ) and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
		set objRS4 = Server.CreateObject("ADODB.Recordset")
		objRS4.Open "Select max(LabDate) as maxlabdate From LabValues Where LabDate < '"&maxdate&"' and PatientID="&Request.QueryString("ID")&" and LabNum IN (83,84,85,86,87,88,89,90,91,92,129,130,131,140,141,142,143,144,145,146) " , oConn, 1, 3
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
				objRS.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and (LabDate = '"&maxdate&"') and LabNum IN (83,84,85,86,87,88,89,90,91,92,129,130,131,140,141,142,143,144,145,146) order by LabDate Asc, LabNum Asc" , oConn, 1, 3
				
				
				'Loop through the recordset objRS adding each record to the objRS1
					Do While Not objRS.EOF
					'Create a new row in our recordset
     					  	 objRS1.AddNew
     					  	objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		 objRS1("LabValue") = objRS("LabValue")
								objRS1("LabNum") = objRS("LabNum")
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
		
				
						Set MindRS = conn_mind.Execute("SELECT code=Trim(test_mcode),result, abn_flag, collect_dttm FROM vw_lab_batt_result_mcode WHERE collect_dttm = '"&maxdate&"' and test_mcode IN ('UCLA','USPG','UTPQL','UKET','UOCULT','UCOL','UPH','UGLUQ','UBILQL','UMICCM','UNIT','UWEST','UURBIL','UMACCM','UWBC','URBC','UBACT','USQEP','URTEPI','UHYALC') and pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")
						Set MindRS1 = conn_mind.Execute("SELECT lab_batt.specimen_type , lab_batt.collect_dttm, lab_result_txt.lab_result_txt, code=Trim(vw_lab_result_mcode.mcode) ,vw_lab_result_mcode.lab_result_seq, vw_lab_result_mcode.lab_batt_seq FROM vw_lab_result_mcode JOIN lab_result_txt ON lab_result_txt.lab_result_seq = vw_lab_result_mcode.lab_result_seq JOIN lab_batt ON lab_batt.lab_batt_seq = vw_lab_result_mcode.lab_batt_seq WHERE note_no=0 AND vw_lab_result_mcode.mcode IN ('UCLA','USPG','UTPQL','UKET','UOCULT','UCOL','UPH','UGLUQ','UBILQL','UMICCM','UNIT','UWEST','UURBIL','UMACCM','UWBC','URBC','UBACT','USQEP','URTEPI','UHYALC') AND lab_batt.collect_dttm = '"&maxdate&"' and vw_lab_result_mcode.pat_no = 'U"&Left(objRS2("HospitalNum"),1)&Mid(objRS2("HospitalNum"),3,2)&Mid(objRS2("HospitalNum"),6,2)&Right(objRS2("HospitalNum"),2)&"' ")

					'Loop through the recordset MindRS1 adding each record to the objRS1
					Do While Not MindRS1.EOF
					If Len(MindRS1("lab_result_txt"))>0 Then
						IF MindRS1("code")="UCOL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 88
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						
						
						IF MindRS1("code")="UCLA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 83
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						
						IF MindRS1("code")="USPG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 84
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						
						IF MindRS1("code")="UPH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 89
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UTPQL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 85
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UGLUQ" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 90
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UKET" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 86
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UBILQL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 91
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UOCULT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 87
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UNIT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 140
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UWEST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 141
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UURBIL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 142
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UMACCM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 143
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UWBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 129
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="URBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 130
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UBACT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 131
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="USQEP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 144
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="URTEPI" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 145
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UMICCM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 92
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="UHYALC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 		objRS1("LabValue") = MindRS1("lab_result_txt")
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 146
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

				End If
					MindRS1.MoveNext
					Loop



					'Loop through the recordset MindRS adding each record to the objRS1
					Do While Not MindRS.EOF
					If Len(MindRS("result")) >0 Then
						IF MindRS("code")="UCOL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 88
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UCLA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 83
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						
						
						IF MindRS("code")="USPG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 84
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UPH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 89
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UTPQL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 85
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UGLUQ" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 90
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						
						
						IF MindRS("code")="UKET" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 86
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UBILQL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 91
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UOCULT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 87
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UNIT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 140
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UWEST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 141
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UURBIL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 142
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UMACCM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 143
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UWBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 129
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="URBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 130
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UBACT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 131
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="USQEP" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 144
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="URTEPI" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 145
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UMICCM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 92
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UHYALC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = MindRS("result")
							objRS1("LabFlag") = MindRS("abn_flag")&""
							objRS1("LabNum") = 146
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
							<td colspan="2" align="left"><font face="Arial Black">Urine Analysis</font></td>
							<td></td>

						</tr>

						

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Color</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 88
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<88 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=88 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>88 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=88 and previousValue<>88 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>88 and previousValue<88 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>


						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Clarity</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 83
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<83 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=83 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>83 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=83 and previousValue<>83 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>83 and previousValue<83 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>


						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Gravity</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 84
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<84 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=84 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>84 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=84 and previousValue<>84 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>84 and previousValue<84 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">pH</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 89
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<89 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=89 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>89 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=89 and previousValue<>89 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>89 and previousValue<89 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Protein</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 85
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<85 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=85 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>85 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=85 and previousValue<>85 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>85 and previousValue<85 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Glucose</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 90
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<90 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=90 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>90 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=90 and previousValue<>90 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>90 and previousValue<90 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ketones</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 86
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<86 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=86 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>86 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=86 and previousValue<>86 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>86 and previousValue<86 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Bilirubin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 91
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<91 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=91 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>91 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=91 and previousValue<>91 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>91 and previousValue<91 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Occult Blood</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 87
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<87 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=87 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>87 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=87 and previousValue<>87 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>87 and previousValue<87 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Nitrite</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 140
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<140 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=140 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>140 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=140 and previousValue<>140 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>140 and previousValue<140 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Leukocyte</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 141
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<141 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=141 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>141 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=141 and previousValue<>141 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>141 and previousValue<141 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Urobilinogen</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 142
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<142 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=142 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>142 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=142 and previousValue<>142 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>142 and previousValue<142 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Macro Comments</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 143
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<143 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=143 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>143 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=143 and previousValue<>143 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>143 and previousValue<143 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">WBC</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 129
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<129 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=129 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>129 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=129 and previousValue<>129 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>129 and previousValue<129 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr><tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">RBC</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 130
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<130 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=130 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>130 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=130 and previousValue<>130 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>130 and previousValue<130 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr><tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Bacteria</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 131
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<131 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=131 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>131 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=131 and previousValue<>131 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>131 and previousValue<131 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr><tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Epith Cells Squamous</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 144
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<144 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=144 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>144 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=144 and previousValue<>144 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>144 and previousValue<144 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr><tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Epith Cells Renal</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 145
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<145 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=145 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>145 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=145 and previousValue<>145 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>145 and previousValue<145 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr><tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Micro Comments</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 92
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<92 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=92 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>92 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=92 and previousValue<>92 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>92 and previousValue<92 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr><tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cast Hyaline</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 146
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<146 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=146 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>146 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=146 and previousValue<>146 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font><font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>146 and previousValue<146 then%>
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
