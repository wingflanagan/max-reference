<%Option Explicit%>
<html>
	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
	</head>
	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
					<%
					Server.ScriptTimeout = 240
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
					Dim oConn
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
					Dim conn_mind,conn_mindh
					Dim MindRS,MindRS1
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jDate
					Dim iDate
					Dim iAdd
					Dim PreviousValue
					Dim MRN,maxdate,sql,maxDt,minduMaxDt,mindhMaxDt,maxMaxDt,LabFirstDate,LabLastDate,h,result

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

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
			<tr>

				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%If objRS2("RenalPatient")=True then response.Write "Renal Patient"%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>

			<%'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")



' *******************************************************************************************************
' * Step0: Add the external Labs data from AddLabValue screen
' *******************************************************************************************************

		If Request.Form("Action") = "Add" Then

					'Set required variables
					adCmdText = 1

					'Start building the SQL string
					For iAdd=1 to 175
					If Len(Request.Form("txtLab"&iAdd))>0 Then
						Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabNum="&iAdd&" and LabDate='" & Cstr(Request.Form("txtLabDate"))&"' " , oConn, 1, 3
						If objRS1.EOF Then

						strInsert = "Insert into LabValues (PatientID"
						strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

						strInsert = strInsert & ", LabNum"
						strValues = strValues &", "&iAdd

						strInsert = strInsert & ", LabDate"
						strValues = strValues &", '" & Cstr(Request.Form("txtLabDate"))&"' "

						strInsert = strInsert & ", LabValue"
						strValues = strValues &", '"& Cstr(Request.Form("txtLab"&iAdd)) & "' "

						strInsert = strInsert & ", EntryBy"
						strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"


						'Create the command object
						Set objCmd = Server.CreateObject("ADODB.Command")

						'Set the command object properties
						Set objCmd.ActiveConnection = oConn
						objCmd.CommandText = strInsert &") "& strValues &")"
						objCmd.CommandType = adCmdText

						'Execute the command
						objCmd.Execute
						'Close and dereference database objects
						Set objCmd = Nothing

						Else
							response.write "This lab date and value already exist. Labs are not saved."
						End If
						objRS1.Close
						Set objRS1 = Nothing
					End If
					Next
			End If


' *******************************************************************************************************
' * Step1: Display the Labs data of a selected recipient from scroll bar
' *******************************************************************************************************
	%>
		<form action="labs.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
		<%Dim monthsback
		Dim oldmonths
		Dim newmonths

		If Request.Form("Action") = "Back" and Len(Request.Form("txtMonths"))>0 Then
		newmonths=Cint(Request.Form("txtMonths"))
		oldmonths=Cint(Request.Form("PreviousMonths"))
		monthsback= oldmonths+ newmonths
		Else
		monthsback=0
		end if%>

		<input type="hidden" name="PreviousMonths" value=<%=monthsback%> >


		<table border=0 cellpadding="0" cellspacing="0" width="100%">
		<tr valign=top>
				<td>Go <input type="text" name="txtMonths" size=4>months
					<input type="hidden" name="Action" value="Back">
					<input type=submit name=btnSubmit value="Back"></td></form>
		<%If FullAccess then%>
			<td><form action="addLabValue.asp?ID=<%=Request.QueryString("ID")%>" method="post" name="frmUpdate">
					<input type="hidden" name="ID" value='<%=Request.QueryString ("ID")%>'>
					<input type=submit name=btnSubmit value="Add External Labs">
					</form></td>
			<%End If%>
			<td><input type="button" value="Print" onclick="window.print();"></input></td>

		</tr>
		</table>
		<%
		' determine the greater lab date within the Mind tables and the MAX LabValue table

		MRN = "U" & Replace(objRS2("HospitalNum"),"-","")

		sql = "SELECT ifnull(max(l.collect_dttm),'1/1/1900') as maxDt" & _
		" FROM pat_id i1,pat_id i2,vw_lab_batt_result_mcode l" & _
		" WHERE i1.id = '" & MRN & "'" & _
		" AND i1.ent_id = i2.ent_id" & _
		" AND i2.id = l.pat_no" & _
		" AND l.test_mcode in ('NA','K','CL','CO2','URIC','CA','HCO3','MG','CRE','BUN','GLU','WBC','RBC','HB','HCT','TSH','IPTH','DOST','RREN','DREN','DSRNR','RDOST','RDSRNR','VITDT','VITD2','VITD3','RVITDO','CHOL','TRIG','HDL','LDL','MALRA','CLEAR','T3', 'T4', 'T4FR', 'A1C', 'RUCATV', 'RUCATI', 'RUEPI', 'CAPT', 'URIPT', 'CTRPT', 'CREPT', 'NAPT', 'ROXLPT','A1CRPD','UWBC','URBC', 'UBACT', 'UEPITH','UCAST','UCRST','METPT','VMAPT','ALB', 'P','GFRA','GFRB','PLT','T3FR','UTPQL','PCRAT','RALUM','FER','TRSATD','HBAG')"
		Set MindRS = conn_mind.Execute(sql)
		minduMaxDt = MindRS("maxDt")
		Set MindRS1 = conn_mindh.Execute(sql)
		mindhMaxDt = MindRS1("maxDt")
		Set objRS4 = oConn.Execute("SELECT isnull(max(LabDate),'1/1/1900') as maxDt FROM LabValues WHERE PatientID = " & Request("ID"))
		maxMaxDt = objRS4("maxDt")
		If CDate(minduMaxDt) > CDate(mindhMaxDt) And CDate(minduMaxDt) > CDate(maxMaxDt) Then
		  maxdate = minduMaxDt
		ElseIf CDate(mindhMaxDt) > CDate(minduMaxDt) And CDate(mindhMaxDt) > CDate(maxMaxDt) Then
		  maxdate = mindhMaxDt
		Else
		  maxdate = maxMaxDt
		End If
		MindRS.close
		Set MindRS = Nothing
		MindRS1.close
		Set MindRS1 = Nothing
		objRS4.close
		Set objRS4 = Nothing

					Set objRS = Server.CreateObject("ADODB.Recordset")
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					LabFirstDate = DateAdd("d",-(15+30*monthsback),maxdate)
					adVarChar = 200
					adInteger = 3
					adDate = 7
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					objRS1.Fields.Append "PatientID", adInteger, 20
					objRS1.Fields.Append "LabValue", adVarChar, 2000
					objRS1.Fields.Append "LabNum", adinteger, 15
					objRS1.Fields.Append "LabDate", adDate, 50
					objRS1.Fields.Append "LabFlag", adVarChar, 20
					objRS1.Fields.Append "EntryBy", adVarChar, 50
					objRS1.Open

					' get external labs
					Set objRS = oConn.Execute("Select * From LabValues Where PatientID="&Request.QueryString("ID")&" and LabDate between '"&LabFirstDate&"' and '"&maxdate&"' order by LabDate,LabNum")

					' get mind labs
					sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.abn_flag,result=ifnull(r.result,-1),result_txt=trim(ifnull(t.lab_result_txt,''))" & _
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
					" AND b.collect_dttm between '" & LabFirstDate & "' and '" & maxdate & "'" & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND r.test_mcode_seq = m.mcode_seq"
					For h = 1 to 2
					  If h = 1 Then
                	    Set MindRS = conn_mind.Execute(sql)
					  Else
                	    Set MindRS = conn_mindh.Execute(sql)
					  End If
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
						IF MindRS("code")="VITD2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 105
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UWBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 129
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="URBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 130
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UBACT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 131
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UEPITH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 132
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UCAST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 133
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UCRST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 134
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RDOST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 101
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RDSRNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 103
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RREN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 102
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GFRA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 48
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GFRB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 176
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 60
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="NA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 1
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="K" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      		objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 2
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update

						End If
						IF MindRS("code")="CL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabNum") = 3
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CO2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 	objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabNum") = 4
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="URIC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 9
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 10
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 12
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HCO3" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 98
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CRE" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 7
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BUN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 6
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GLU" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 5
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="WBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 15
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RBC" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 100
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HCT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 16
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 94
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TSH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 82
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="IPTH" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 74
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="DOST" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 101
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="RREN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 102
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="DREN" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 102
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="DSRNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 103
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RDSRNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 103
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="VITDT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 104
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="VITD2" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 105
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="VITD3" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 106
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RVITDO" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 107
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="CHOL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 13
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRIG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	 objRS1("LabFlag") = ""
							objRS1("LabValue") = result
							objRS1("LabNum") = 14
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HDL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 35
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="LDL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 36
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="MALRA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 108
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CLEAR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 29
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="T3" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 79
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="T4" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 81
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="T4FR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 118
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="A1C" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 119
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RUCATV" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 120
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RUCATI" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 121
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RUEPI" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 122
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CAPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 123
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="URIPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 124
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CTRPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 125
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="CREPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 126
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="NAPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 127
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="ROXLPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 128
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="A1CRPD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 119
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="METPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 135
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="VMAPT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 136
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="ALB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 27
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="P" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 11
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GFRA" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 48
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="GFRB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 176
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="T3FR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 139
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 18
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="UTPQL" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 85
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="PCRAT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 147
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="RALUM" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 168
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="FER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 54
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="TRSATD" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		 objRS1("PatientID") = CLng(Request.QueryString("ID"))
        			      	 	objRS1("LabValue") = result
							objRS1("LabFlag") = ""
							objRS1("LabNum") = 53
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
					   End If
					   MindRS.MoveNext
					  Loop
					  MindRS.Close
					  Set MindRS = Nothing
					Next
					conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing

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
        				objRS1("LabFlag") = ""
        				If Len(objRS("EntryBy"))>0 then
							objRS1("EntryBy") = objRS("EntryBy")
						End IF
						objRS1.Update

					objRS.MoveNext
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>2 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=2 and previousValue<>2 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font> </td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>3 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=3 and previousValue<>3 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>4 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=4 and previousValue<>4 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>10 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=10 and previousValue<>10 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>12 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=12 and previousValue<>12 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HCO3</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 98
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<98 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=98 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>98 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=98 and previousValue<>98 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>98 and previousValue<98 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Uric Acid</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>9 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=9 and previousValue<>9 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>7 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=7 and previousValue<>7 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>6 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=6 and previousValue<>6 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">GLUC</font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>5 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=5 and previousValue<>5 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>27 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=27 and previousValue<>27 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>11 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=11 and previousValue<>11 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ca/P04</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 169
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<169 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=169 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>169 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=169 and previousValue<>169 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>169 and previousValue<169 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">eGFR (European American)</font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>48 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=48 and previousValue<>48 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">eGFR (African American)</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 176
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<176 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=176 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>176 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=176 and previousValue<>176 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>176 and previousValue<176 then%>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>15 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=15 and previousValue<>15 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">RBC</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 100
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<100 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=100 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>100 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=100 and previousValue<>100 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>100 and previousValue<100 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PLT</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>18 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=18 and previousValue<>18 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>16 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=16 and previousValue<>16 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hb</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>94 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=94 and previousValue<>94 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">TSH</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 82
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<82 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=82 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>82 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=82 and previousValue<>82 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>82 and previousValue<82 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">T3</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 79
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<79 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=79 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>79 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=79 and previousValue<>79 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>79 and previousValue<79 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>

						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">T3Free</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 139
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<139 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=139 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>139 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=139 and previousValue<>139 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>139 and previousValue<139 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">T4</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 81
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<81 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=81 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>81 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=81 and previousValue<>81 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>81 and previousValue<81 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">T4 Free</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 118
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<118 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=118 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>118 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=118 and previousValue<>118 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>118 and previousValue<118 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Hb A1C</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 119
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<119 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=119 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%> </font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>119 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=119 and previousValue<>119 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>119 and previousValue<119 then%>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>74 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=74 and previousValue<>74 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="left"><font face="Arial Black">Aldosterone</font></td>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Aldosterone</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 101
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<101 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=101 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>101 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=101 and previousValue<>101 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>101 and previousValue<101 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Renin</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 102
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<102 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=102 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>102 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=102 and previousValue<>102 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>102 and previousValue<102 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">ARR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 103
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<103 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=103 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>103 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=103 and previousValue<>103 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>103 and previousValue<103 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>

						<tr>
							<td align="left"><font face="Arial Black">Vitamin D</font></td>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">VitD(25)tot</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 104
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<104 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=104 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>104 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=104 and previousValue<>104 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>104 and previousValue<104 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vit D2</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 105
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<105 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=105 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>105 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=105 and previousValue<>105 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>105 and previousValue<105 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Vit D3</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 106
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<106 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=106 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>106 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=106 and previousValue<>106 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>106 and previousValue<106 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">VitD(1,25-dihy)</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>107 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=107 and previousValue<>107 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="left"><font face="Arial Black">Lipids</font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>13 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=13 and previousValue<>13 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>14 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=14 and previousValue<>14 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>35 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=35 and previousValue<>35 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>36 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=36 and previousValue<>36 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="left"><font face="Arial Black">Adequacy</font></td>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">eKt/V</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 170
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<170 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=170 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>170 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=170 and previousValue<>170 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>170 and previousValue<170 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">PCRn</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 171
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<171 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=171 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>171 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=171 and previousValue<>171 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>171 and previousValue<171 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Pre BUN</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 173
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<173 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=173 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>173 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=173 and previousValue<>173 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>173 and previousValue<173 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Post BUN</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 172
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<172 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=172 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>172 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=172 and previousValue<>172 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>172 and previousValue<172 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">spKt/V</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 174
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<174 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=174 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>174 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=174 and previousValue<>174 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>174 and previousValue<174 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">URR</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 175
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<175 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=175 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>175 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=175 and previousValue<>175 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>175 and previousValue<175 then%>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>54 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=54 and previousValue<>54 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Transferrin %Sat</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>53 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=53 and previousValue<>53 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Aluminum</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 168
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<168 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=168 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>168 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=168 and previousValue<>168 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>168 and previousValue<168 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">HBsAg</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
									<%Elseif objRS1("LabNum")>60 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=60 and previousValue<>60 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font></td>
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
							<td align="left"><font face="Arial Black">Urine</font></td>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Metanephrine</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 135
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<135 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=135 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>135 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=135 and previousValue<>135 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>135 and previousValue<135 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">VMA</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 136
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<136 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=136 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>136 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=136 and previousValue<>136 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>136 and previousValue<136 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Catecholamine</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 120
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<120 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=120 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>120 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=120 and previousValue<>120 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>120 and previousValue<120 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Catechol Interv</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 121
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<121 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=121 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>121 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=121 and previousValue<>121 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>121 and previousValue<121 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Epinephrine</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 122
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<122 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=122 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>122 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=122 and previousValue<>122 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>122 and previousValue<122 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Ca/24h</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>123 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=123 and previousValue<>123 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Uric Acid/24h</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 124
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<124 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=124 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>124 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=124 and previousValue<>124 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>124 and previousValue<124 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Citrate/24h</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 125
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<125 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=125 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>125 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=125 and previousValue<>125 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>125 and previousValue<125 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cr/24h</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>126 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=126 and previousValue<>126 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Cr Clear</font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>29 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=29 and previousValue<>29 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>85 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=85 and previousValue<>85 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Protein/Cr</font></td>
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
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Na/24h</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 127
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<127 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=127 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>127 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=127 and previousValue<>127 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>127 and previousValue<127 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Oxalate/24h</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 128
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<128 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=128 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>128 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=128 and previousValue<>128 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>128 and previousValue<128 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>

						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Alb/Cr</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 108
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<108 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=108 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>108 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=108 and previousValue<>108 then%>
									<td align="center"><font size="-2"><%=objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>108 and previousValue<108 then%>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>129 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=129 and previousValue<>129 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>129 and previousValue<129 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>130 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=130 and previousValue<>130 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>130 and previousValue<130 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>

						<tr>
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
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>131 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=131 and previousValue<>131 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>131 and previousValue<131 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Epith</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 132
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<132 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=132 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>132 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=132 and previousValue<>132 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>132 and previousValue<132 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Casts</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 133
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<133 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=133 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>133 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=133 and previousValue<>133 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>133 and previousValue<133 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td align="center" width="5%" bgcolor="#dbdbdb"><font size="-2">Crystals</font></td>
							<%objRS1.MoveFirst
							jDate = 0
							previousValue = 134
							Do While not objRS1.EOF
							iDate = objRS1("LabDate")
								If (not iDate = jDate) then
									if previousValue<134 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End If
									if objRS1("LabNum")=134 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>134 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if
								Else

									if objRS1("LabNum")=134 and previousValue<>134 then%>
									<td align="center"><font size="-2"><%if ISNumeric(objRS1("LabValue")) then response.write Round(objRS1("LabValue"),2) else response.write objRS1("LabValue")%></font> <font size="-2" color="red"><%=objRS1("LabFlag")%></font></td>
									<%Elseif objRS1("LabNum")>134 and previousValue<134 then%>
									<td align="center"><font size="-2">&nbsp;</font></td>
									<%End if

								End If
							jDate = objRS1("LabDate")
							previousValue = objRS1("LabNum")
							objRS1.MoveNext
							Loop%>
						</tr>
						<tr>
							<td bgcolor="#dbdbdb"><font size="-2">Entered by</font></td>
							<%objRS1.MoveFirst
								jDate = 0
								iDate = objRS1("LabDate")
								Do While not objRS1.EOF%>

								<%If not iDate = jDate then%>
								<td align="center"><font size="-2"><%=objRS1("EntryBy")%>&nbsp;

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


				<br>

			<%End IF
					objRS.Close
					Set objRS = Nothing
					objRS1.Close
					Set objRS1 = Nothing
					objRS2.Close
					Set objRS2 = Nothing
					Set objParm2 = Nothing
					Set objCmd2 = Nothing
					oConn.Close
					Set oConn = Nothing
					%>
					</p>
					</td>
			</tr>
		</table>
	</body>
</html>