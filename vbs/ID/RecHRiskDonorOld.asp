

<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>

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
					Dim MindRSApp
					Dim ApptDt
					Dim conn_mindh
					Dim conn_mind
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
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
					Dim conn_tatyana
					Dim MindRS
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jstep
					Dim MRN
					Dim DateOfTx
					Dim CurrentDate
					Dim maxtiterdate
					Dim maxlabsdate
					Dim MindRS1
					Dim TimeFromTX
					Dim OneMonthMarker
					Dim ThreeMonthMarker
					Dim TwelveMonthMarker
					Dim MonthMarker
					Dim sql
					DIm objRSTest
					Dim myMail
					Dim UserRS
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Server.ScriptTimeout = 180

					Set conn_tatyana = Server.CreateObject("ADODB.Connection")
					conn_tatyana.Open Session("conn_mind")


					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
%>


				<td valign="top" width="597">




			<%adCmdText = 1



			If Request.Form("Action") = "Save" Then

					'Set required variables
					adCmdText = 1

					Set objRS1 =  Server.CreateObject("ADODB.Recordset")
					objRS1.Open "Select* from max_adm.listIDReviewHRD where Datediff(m,TxDate,GetDate())<=14 ", oConn, 1, 3

					Do While not objRS1.EOF
						If Request.Form("txtRemoved"&objRS1("HRID"))=1 then

						'Start building the SQL string to update  table
						strSQL = "UPDATE IDReviewHighRiskDonors SET "

						strSQL = strSQL & " Removed = '1'"


						'Set the Where clause
						strSQL = strSQL & " Where (HRID =" & objRS1("HRID")&") "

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
						End IF
					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing

				End If
					%>

			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of Recipients of Organs from CDC Increased Risk - All Solid Organs</b></font></td>
					</tr>
			</table>

            <br />Standard testing protocol 1, 3, and 12 months post transplant: HepB sAb, Hep B sAg, Hep B cAb, HIV1&2, HIV RNA, Hep C Ab, Hep C RNA
            <br /><br /><b>Prior 1 year post-transplant</b>

			<%
			Set objRS = Server.CreateObject("ADODB.Recordset")
			if Request.QueryString("ORD")="PA" then
			objRS.Open "Select * From max_adm.listIDReviewHRD where Datediff(m,TxDate,GetDate())<=14 order by LastName ASC ", oConn, 1, 3
			Elseif Request.QueryString("ORD")="OR" then
			objRS.Open "Select * From max_adm.listIDReviewHRD where Datediff(m,TxDate,GetDate())<=14 order by Organ ASC ", oConn, 1, 3
			Elseif Request.QueryString("ORD")="DA" then
			objRS.Open "Select * From max_adm.listIDReviewHRD where Datediff(m,TxDate,GetDate())<=14 order by TxDate ASC", oConn, 1, 3
			Else
			objRS.Open "Select * From max_adm.listIDReviewHRD where Datediff(m,TxDate,GetDate())<=14 order by TxDate DESC", oConn, 1, 3
			End If
			%>


			<form action="RecHRiskDonor.asp" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				<th bgcolor="#dbdbdb"><font size="-1">Remove</font></th>
				<th bgcolor="#dbdbdb">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/RecHRiskDonor.asp_ORD=PA><font size="-1">Patient Name</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/RecHRiskDonor.asp_ORD=OR ><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/RecHRiskDonor.asp_ORD=DA ><font size="-1">Tx Date</font></a></th>


				<th bgcolor="#dbdbdb" ><font size="-1" color="red">1 Month Target</font></th>

				<th bgcolor="#dbdbdb" ><font size="-1" color="red">3 Months Target</font></th>

				<th bgcolor="#dbdbdb" ><font size="-1" color="red">12 Months Target</font></th>
				<th bgcolor="#dbdbdb" ><font size="-1" color="green">Next Appoint</font></th>
			<%
				Do While not objRS.EOF

				    	MRN = "U" & Replace(objRS("HospitalNum"),"-","")

							Set myMail=CreateObject("CDO.Message")
							myMail.Subject="You have a message in MAX"
							myMail.From="mpeccoud@uw.edu"
							'myMail.Cc="kbritten@uw.edu"

							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/sendusing") = 2
							'Name or IP of Remote SMTP Server
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserver") = "mailhost.mcis.washington.edu"
							'Server port (typically 25)
							myMail.Configuration.Fields.Item _
							("http://schemas.microsoft.com/cdo/configuration/smtpserverport") = 25

							myMail.Configuration.Fields.Update



							'myMail.To="mkester@uw.edu; jboyer@uw.edu"
							myMail.To="mpeccoud@uw.edu"





					set objRS3 = Server.CreateObject("ADODB.Recordset")
					Set objRS1 = Server.CreateObject("ADODB.Recordset")


					objRS3.Open "Select * From LabValues Where PatientID="&objRS("PatientID")&" and LabDate>'"&objRS("TxDate")&"' and LabNum in (65, 63, 61, 60, 109, 62,113, 148, 193, 111 ,112) " , oConn, 1, 3





                    sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,r.result,result_txt=trim(ifnull(t.lab_result_txt,'')),r.abn_flag,b.result_status,origin=i2.id_domain" & _
            " FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            " LEFT JOIN lab_result_txt t" & _
            " ON r.pat_no = t.pat_no" & _
            " AND r.lab_result_seq = t.lab_result_seq" & _
            " AND t.lab_result_txt_order = 0" & _
            " AND t.note_no = 0," & _
            " mcode m" & _
            " WHERE i1.id = '" + MRN + "'" & _
            " AND i1.ent_id = i2.ent_id" & _
            " AND i2.id = b.pat_no" & _
            " AND b.collect_dttm > date('"&objRS("TxDate")&"') " & _
            " AND b.pat_no = r.pat_no" & _
            " AND b.lab_batt_seq = r.lab_batt_seq" & _
            " AND r.test_mcode_seq = m.mcode_seq" & _
            " AND m.mcode in ('H12ER','HCABR','HBAG','BSAB','IUAB','BCAB','HBVPQR','HBVQR','HCQNR','HRRSLT','HAGAB','H1WR','HEAG','HEAB')"

                    Set mindRS = conn_mind.Execute(sql)
                    Set mindRS1 = conn_mindh.Execute(sql)

					adVarChar = 200
					adInteger = 3
					adDate = 7


					'Our LabValue or result field
        				objRS1.Fields.Append "LabValue", adVarChar, 2000

					'Our LabNum field
        				objRS1.Fields.Append "LabNum", adVarChar, 2000

					'Our LabDate field
        				objRS1.Fields.Append "LabDate", adDate, 50

					'Open the recordset
					objRS1.Open

					'Loop through the recordset MindRS1 adding each record to the objRS1
					Do While Not MindRS1.EOF
					If Len(MindRS1("result_txt"))>0 or Len(MindRS1("result"))>0 Then

						IF MindRS1("code")="H12ER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HAGAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="H1WR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HCABR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HCV"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBVsAg"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="BSAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="BCAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBVcAb"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HEAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBeAb"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HEAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBeAg"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HRRSLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(11,Left(Cstr(MindRS1("result_txt")),10))
							objRS1("LabNum") = "HIVRNA"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HCQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HCVPCR"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS1("code")="HBVQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBVPCR"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS1("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS1("result")&" "&Left(Cstr(MindRS1("result_txt")),10)
							objRS1("LabNum") = "HBVPCR"
							objRS1("LabDate") = MindRS1("collect_dttm")
        						objRS1.Update
						End If

					End If
					MindRS1.MoveNext
					Loop

					'Loop through the recordset MindRS adding each record to the objRS1
					Do While Not MindRS.EOF
					If Len(MindRS("result_txt"))>0 or Len(MindRS("result"))>0 Then
						IF MindRS("code")="H12ER" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="H1WR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HAGAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HCABR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HCV"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HBAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBVsAg"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HEAG" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBeAg"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HEAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBeAb"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BSAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="IUAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="BCAB" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBVcAb"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HRRSLT" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HIVRNA"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HCQNR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HCVPCR"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

						IF MindRS("code")="HBVQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBVPCR"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If
						IF MindRS("code")="HBVPQR" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = MindRS("result")&" "&Left(Cstr(MindRS("result_txt")),10)
							objRS1("LabNum") = "HBVPCR"
							objRS1("LabDate") = MindRS("collect_dttm")
        						objRS1.Update
						End If

					End If
					MindRS.MoveNext
					Loop

					'Loop through the recordset objRS3 adding each record to the objRS1
					Do While Not objRS3.EOF

						IF objRS3("LabNum")="65" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HIV"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="63" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HCV"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="60" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVsAg"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="61" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="109" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVsAb"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="62" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					  		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVcAb"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="193" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HIVRNA"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If

						IF objRS3("LabNum")="148" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HCVPCR"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If

						IF objRS3("LabNum")="113" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVPCR"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If
						IF objRS3("LabNum")="113" THEN
							'Create a new row in our recordset
     					   		objRS1.AddNew
     					   		objRS1("LabValue") = objRS3("LabValue")
							objRS1("LabNum") = "HBVPCR"
							objRS1("LabDate") = objRS3("LabDate")
        						objRS1.Update
						End If

					objRS3.MoveNext
					Loop


					objRS1.Sort = "LabDate "

                    ' get scheduled appt date
				  sql = "SELECT min(appt_start_dttm)" & _
				  " FROM appt_sch" & _
				  " WHERE pat_no = 'U" & replace(objRS("HospitalNum"),"-","") & "'" & _
				  " AND appt_poc = '046'" & _
				  " AND rev_status = 'A'" & _
				  " AND appt_status = 'SCH'"
				  Set MindRSApp = conn_mind.Execute(sql)
				  If Not MindRSApp.EOF Then
				    apptDt = MindRSApp(0)
				  Else
				    apptDt = ""
				  End If
				  MindRSApp.Close
				  Set MindRSApp = Nothing

				%>
				<tr>
					<td align="center"><input type=checkbox name="txtRemoved<%=objRS("HRID")%>" value=1 ></td>
					<td align="center" width="14%">
					<%  if objRS("Organ")="Lung" or objRS("Organ")="Lung&Heart" then%>
					<a  href=<%=Session("max2Url")%>lung/default.aspx?tab=labs&page=labs.aspx&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>&app=lung target="MAXLab"><%=objRS("Lastname")&", "&objRS("Firstname")%></a></td>
					<%elseif objRS("Organ")="Heart" then %>
					<a href=<%=Session("max2Url")%>Heart/default.aspx?tab=labs&page=labs.aspx&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>&app=heart target="MAXLab"><%=objRS("Lastname")&", "&objRS("Firstname")%></a></td>
					<%else %>
					<a  href=<%=Session("max2Url")%>default.aspx?tab=labs&page=labs.aspx&ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>&app= target="MAXLab"><%=objRS("Lastname")&", "&objRS("Firstname")%></a></td>
					<%end if %>

					<td align="center" width="14%"><font size="-2"><%=objRS("HospitalNum")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS("Organ")%></font>&nbsp;</td>
					<td align="center"><font size="-2"><%=objRS("TxDate")%></font>&nbsp;</td>
					<%OneMonthMarker = 0
					  ThreeMonthMarker = 0
					  TwelveMonthMarker = 0


						MonthMarker = Datediff("m",objRS("TxDate"),currentDate)%>



						<td align="center"><font size="-2" color="red">
					<%If not objRS1.EOF then%>
						<%Do while objRS1("LabDate")<DateAdd("ww",6,objRS("TxDate")) %>
						<%IF objRS1("LabDate")>=DateAdd("ww",2,objRS("TxDate")) and objRS1("LabDate")<DateAdd("ww",6,objRS("TxDate"))  then
					    	response.write objRS1("LabDate")&": "
					    	currentDate=objRS1("LabDate")%>
					    	<table>
						    <%Do while currentDate=objRS1("LabDate")%>
					    	<tr><td><font size="-2" color="red"><%=objRS1("LabNum")&"</td>"%><td><font size="-2" color="red"><%=objRS1("LabValue")%></td></tr>
						    <%objRS1.MoveNext
						    if objRS1.EOF then exit Do
						    Loop%>
                            </table>

                        <%exit Do
                        else
                            if  Datediff("ww",objRS("TxDate"), Date())>6 and  IsNull(objRS("OneMonthEmailed"))  then
                                myMail.TextBody="High risk donor monitoring for 1 month labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                                myMail.Send
                                strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " OneMonthEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
                             End If

                            objRS1.MoveNext
                            if objRS1.EOF then exit Do
                         end if
						 Loop
						If not objRS1.EOF then
				      	If objRS1("LabDate")>=DateAdd("ww",6,objRS("TxDate")) and IsNull(objRS("OneMonthEmailed"))  then
				      	    myMail.TextBody="High risk donor monitoring for 1 month labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                            myMail.Send
                            strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " OneMonthEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing

				      	End If
				      	End If
				     Else
				       if  Datediff("ww",objRS("TxDate"), Date())>6 and IsNull(objRS("OneMonthEmailed"))  then
				       myMail.TextBody="High risk donor monitoring for 1 month labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                       myMail.Send
                       strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " OneMonthEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
						 End If
					 End If %>
                      </font>&nbsp;</td>



					<td align="center"><font size="-2" color="red">
					<%If not objRS1.EOF then%>
						<%Do while objRS1("LabDate")<DateAdd("m",4,objRS("TxDate")) %>
						<%IF objRS1("LabDate")>=DateAdd("m",2,objRS("TxDate")) and objRS1("LabDate")<DateAdd("m",4,objRS("TxDate"))  then
					    	response.write objRS1("LabDate")&": "
					    	currentDate=objRS1("LabDate")%>
					    	<table>
						    <%Do while currentDate=objRS1("LabDate")%>
					    	<tr><td><font size="-2" color="red"><%=objRS1("LabNum")&"</td>"%><td><font size="-2" color="red"><%=objRS1("LabValue")%></td></tr>
						    <%objRS1.MoveNext
						    if objRS1.EOF then exit Do
						    Loop%>
                            </table>

                        <%exit Do
                         else
                            if  Datediff("m",objRS("TxDate"), Date())>4 and IsNull(objRS("ThreeMonthEmailed"))  then
                                myMail.TextBody="High risk donor monitoring for 3 months labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                                myMail.Send
                                strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " ThreeMonthEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
                             End If

                            objRS1.MoveNext
                            if objRS1.EOF then exit Do
                         end if
						 Loop
						 If not objRS1.EOF then
				      	If objRS1("LabDate")>=DateAdd("m",4,objRS("TxDate")) and IsNull(objRS("ThreeMonthEmailed"))  then
				      	    myMail.TextBody="High risk donor monitoring for 3 months labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                            myMail.Send
                            strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " ThreeMonthEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
				      	End If
				      	End If
				     Else
				       If Datediff("m",objRS("TxDate"), Date())>4 and IsNull(objRS("ThreeMonthEmailed"))  then
				       myMail.TextBody="High risk donor monitoring for 3 months labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                       myMail.Send
                       strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " ThreeMonthEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
                       End If
					 End If %>
                      </font>&nbsp;</td>



					<td align="center"><font size="-2" color="red">
					<%If not objRS1.EOF then%>
						<%Do while objRS1("LabDate")<DateAdd("m",14,objRS("TxDate")) %>
						<%IF objRS1("LabDate")>=DateAdd("m",10,objRS("TxDate")) and objRS1("LabDate")<DateAdd("m",14,objRS("TxDate"))  then
					    	response.write objRS1("LabDate")&": "
					    	currentDate=objRS1("LabDate")%>
					    	<table>
						    <%Do while currentDate=objRS1("LabDate")%>
					    	<tr><td><font size="-2" color="red"><%=objRS1("LabNum")&"</td>"%><td><font size="-2" color="red"><%=objRS1("LabValue")%></td></tr>
						    <%objRS1.MoveNext
						    if objRS1.EOF then exit Do
						    Loop%>
                            </table>

                        <%exit Do
                         else
                            if  Datediff("m",objRS("TxDate"), Date())>14 and IsNull(objRS("OneYearEmailed"))  then
                                myMail.TextBody="High risk donor monitoring for 12 months labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                                myMail.Send
                                strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " OneYearEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
                             End If

                            objRS1.MoveNext
                            if objRS1.EOF then exit Do
                         end if
						 Loop
						 If not objRS1.EOF then
				      	If objRS1("LabDate")>=DateAdd("m",14,objRS("TxDate")) and IsNull(objRS("OneYearEmailed"))  then
				      	    myMail.TextBody="High risk donor monitoring for 12 months labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                            myMail.Send
                            strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " OneYearEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
				      	End If
				      	End If
				     Else
				       if Datediff("m",objRS("TxDate"), Date())>14 and  IsNull(objRS("OneYearEmailed"))  then
				       myMail.TextBody="High risk donor monitoring for 12 months labs missing on patient "&objRS("Firstname")&" "&objRS("Lastname")&" "&MRN
                       myMail.Send
                       strSQL = "UPDATE IDReviewHighRiskDonors SET "
        						strSQL = strSQL & " OneYearEmailed = '1'"
     						    strSQL = strSQL & " Where (HRID =" & objRS("HRID")&") "
        						Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strSQL
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
                       End If
					 End If %>
                      </font>&nbsp;</td>




					<td align="center"><font size="-2" color="green"><i><%=apptDt%></i></font>&nbsp;</td>
					</tr>
				<%
					objRS1.Close
					Set objRS1 = Nothing
					objRS3.Close
					Set objRS3 = Nothing
					MindRS.Close
					Set MindRS = Nothing
					MindRS1.Close
					Set MindRS1 = Nothing

                    set myMail=Nothing

				objRS.MoveNext

				Loop%>


			<%

			objRS.Close
			Set objRS = Nothing%>
				</table>





					<%'Verify user access rights


					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Employees WHERE Job='Nurse' and EmployeeLogin = '" &Session("user_id")& "'")


					If not UserRS.EOF then%>
					<input type="hidden" name="Action" value="Save">
					<input type=submit name=btnSubmit value="Save">
					<%End If
					UserRS.Close
					Set UserRS=Nothing%>

					</form>



					<%


					oConn.Close
					Set oConn = Nothing

					conn_tatyana.Close
					Set conn_tatyana = Nothing
					conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>