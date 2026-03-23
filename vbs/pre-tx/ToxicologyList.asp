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
					Dim sql
                    Dim MRN
					Dim objRSmax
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
					Dim conn_mindh
					Dim conn_mind
					Dim conn_tatyana
					Dim MindRS
					Dim adVarChar
					Dim adDate
					Dim istep
					Dim jstep
					Dim DateOfTx
					Dim MindRS1
					Dim toxResult
					DIm objRSTest
					Dim UserRS
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim resultDate


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					Server.ScriptTimeout = 180

					Set conn_mind = Server.CreateObject("ADODB.Connection")
					conn_mind.Open Session("conn_mind")


					Set conn_mindh = Server.CreateObject("ADODB.Connection")
					conn_mindh.Open Session("conn_mindh")



					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
                %>
                <td valign="top" width="597">

    <%

			Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qToxicologyList where ToxScreening = 1 order by  Patientname ASC, RequestedDate Asc" , oConn, 1, 3

			adCmdText = 1

                Do While not objRS1.EOF

				MRN = "U" & Replace(objRS1("HospitalNum"),"-","")

						 sql = "SELECT DISTINCT code=trim(m.mcode),b.collect_dttm,result=isnull(r.result,-1),result_txt=trim(isnull(t.lab_result_txt,''))" & _
            		" FROM pat_id i1,pat_id i2,lab_batt b,lab_result r" & _
            		" LEFT JOIN lab_result_txt t" & _
            		" ON r.pat_no = t.pat_no" & _
            		" AND r.lab_result_seq = t.lab_result_seq" & _
            		" AND t.lab_result_txt_order = 0" & _
            		" AND t.note_no = 0" & _
            		" AND t.lab_result_txt not like '%Wrong test%'" & _
            		" AND t.lab_result_txt not like '%Canceled%'" & _
            		" AND t.lab_result_txt not like '%Data entry correction%'," & _
            		" mcode m" & _
            		" WHERE i1.id = '" & MRN & "'" & _
            		" AND i1.ent_id = i2.ent_id" & _
            		" AND b.collect_dttm < dateadd(d,15,'"&objRS1("RequestedDate")&"')   " & _
            		" AND b.collect_dttm > dateadd(d,-15,'"&objRS1("RequestedDate")&"')   " & _
            		" AND i2.id = b.pat_no " & _
            		" AND b.pat_no = r.pat_no" & _
            		" AND b.lab_batt_seq = r.lab_batt_seq" & _
            		" AND m.mcode in ('UNICQL','UCOTQL','UBRBQL','UBNZQL','UCOCQL','UETOH','UMDNQL','UOPIQL','UPCPQL','UTHCQL','UTRIQL','RPETHR')"& _
            		" AND r.test_mcode_seq = m.mcode_seq"& _
            		" ORDER BY b.collect_dttm"


                    Set MindRS = conn_mind.Execute(sql)
            		Do While not MindRS.EOF
            		resultDate = MindRS("collect_dttm")
            		    Set objRS2 = Server.CreateObject("ADODB.Recordset")
		            	objRS2.Open "Select * From ToxicologyList where ToxID = '"&objRS1("ToxID")&"' and UWResultDate = '"&resultDate&"'" , oConn, 1, 3

			            If objRS2.EOF then
			                'Start building the SQL string to update insurance table
						        strSQL = "UPDATE ToxicologyList SET "

						        strSQL = strSQL & " UWResultDate = '"& Cstr(resultDate)&"'"
						        'Set the Where clause
						        strSQL = strSQL & " Where (ToxID =" & objRS1("ToxID")&") "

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

			            End If

			            objRS2.Close
					    Set objRS2 = Nothing

					MindRS.MoveNext
				    Loop

					mindRS.Close
					Set mindRS = Nothing


					objRS1.MoveNext
					Loop

					objRS1.Close
					Set objRS1 = Nothing


			'Display all patients on toxicology requested list

                    %>
                    <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb">
                        <tr>
                            <td>
                                <font color="#191995" size="3"><b>List of Tox Screenings</b></font>
                            </td>
                        </tr>
                    </table>
                    <br /><br />

                    <table border="1" cellpadding="0" cellspacing="0" width="100%">
                        <th bgcolor="#dbdbdb">
                            <font size="-1">Patient Name</font>
                </th>
                <th bgcolor="#dbdbdb">
                    <font size="-1">UHospital Number</font>
                </th>
                <th bgcolor="#dbdbdb">
                    <font size="-1">Organ</font>
                </th>
                <th bgcolor="#dbdbdb">
                    <font size="-1">Patient Status</font>
                </th>
                <th bgcolor="#dbdbdb">
                    <font size="-1">Last Requested Date</font>
                </th>
                <th bgcolor="#dbdbdb">
                    <font size="-1">______Result_Date_&_Detailed_Positive_Results______</font>
                </th>

                <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qLastRequestedTox where ToxScreening = 1 order by  Patientname ASC" , oConn, 1, 3


				Do While not objRS1.EOF


                %>
                <tr>
                    <td align="center" width="14%">
                        <a target="_top" href='<%=Session("max2Url")%>default.aspx?tab=pretx&page=vbs/pre-tx/toxicology.asp&Referral=<%=objRS1("ReferralID")%>&ID=<%=objRS1("PatientID")%>&MRN=U<%=Replace(objRS1("HospitalNum"),"-","")%>'>
                            <%=objRS1("Patientname")%></a>
                    </td>
                    <td align="center" width="14%">
                        <font size="-2">
                            <%=objRS1("HospitalNum")%></font>&nbsp;
                    </td>
                    <td align="center">
                        <font size="-2">
                            <%=objRS1("Organ")%></font>&nbsp;
                    </td>
                    <td align="center" width="14%">
                        <font size="-2">
                            <%=objRS1("PatientStatus")%></font>&nbsp;
                    </td>
                    <td align="center">
                        <font size="-2">
                            <%=objRS1("LastRequestedDate")%></font>&nbsp;
                    </td>
                    <td align="center">

                        <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
			        objRS3.Open "Select * From max_adm.qToxicologyList where PatientID = "&objRS1("PatientID")&" order by   RequestedDate Asc" , oConn, 1, 3


				Do While not objRS3.EOF

				toxResult = ""
				If InStr(objRS3("Nicotine"),"Pos")>0 or InStr(objRS3("Nicotine"),"pos")>0  or InStr(objRS3("Nicotine"),"+")>0 then
				toxResult = toxResult&"Nicotine: "&objRS3("Nicotine")&"; "
				End If
				If InStr(objRS3("Cotinine"),"Pos")>0 or InStr(objRS3("Cotinine"),"pos")>0  or InStr(objRS3("Cotinine"),"+")>0 then
				toxResult = toxResult&"Cotinine: "&objRS3("Cotinine")&"; "
				End If
				If InStr(objRS3("Amphet"),"Pos")>0 or InStr(objRS3("Amphet"),"pos")>0  or InStr(objRS3("Amphet"),"+")>0 then
				toxResult = toxResult&"Amphet: "&objRS3("Amphet")&"; "
				End If
				If InStr(objRS3("Barbiturate"),"Pos")>0 or InStr(objRS3("Barbiturate"),"pos")>0  or InStr(objRS3("Barbiturate"),"+")>0 then
				toxResult = toxResult&"Barbiturate: "&objRS3("Barbiturate")&"; "
				End If
				If InStr(objRS3("Benzodiazepines"),"Pos")>0 or InStr(objRS3("Benzodiazepines"),"pos")>0  or InStr(objRS3("Benzodiazepines"),"+")>0 then
				toxResult = toxResult&"Benzodiazepines: "&objRS3("Benzodiazepines")&"; "
				End If
				If InStr(objRS3("Cocaine"),"Pos")>0 or InStr(objRS3("Cocaine"),"pos")>0  or InStr(objRS3("Cocaine"),"+")>0 then
				toxResult = toxResult&"Cocaine: "&objRS3("Cocaine")&"; "
				End If
				If InStr(objRS3("Alcohol"),"Pos")>0 or InStr(objRS3("Alcohol"),"pos")>0  or InStr(objRS3("Alcohol"),"+")>0 then
				toxResult = toxResult&"Alcohol: "&objRS3("Alcohol")&"; "
				End If
				If InStr(objRS3("Methadone"),"Pos")>0 or InStr(objRS3("Methadone"),"pos")>0  or InStr(objRS3("Methadone"),"+")>0 then
				toxResult = toxResult&"Methadone: "&objRS3("Methadone")&"; "
				End If
				If InStr(objRS3("Opiates"),"Pos")>0 or InStr(objRS3("Opiates"),"pos")>0  or InStr(objRS3("Opiates"),"+")>0 then
				toxResult = toxResult&"Opiates: "&objRS3("Opiates")&"; "
				End If
				If InStr(objRS3("Cannabinoids"),"Pos")>0 or InStr(objRS3("Cannabinoids"),"pos")>0  or InStr(objRS3("Cannabinoids"),"+")>0 then
				toxResult = toxResult&"Cannabinoids: "&objRS3("Cannabinoids")&"; "
				End If
				If InStr(objRS3("Phencyclidine"),"Pos")>0 or InStr(objRS3("Phencyclidine"),"pos")>0  or InStr(objRS3("Phencyclidine"),"+")>0 then
				toxResult = toxResult&"Phencyclidine: "&objRS3("Phencyclidine")&"; "
				End If
				If InStr(objRS3("TricyclicAntidep"),"Pos")>0 or InStr(objRS3("TricyclicAntidep"),"pos")>0  or InStr(objRS3("TricyclicAntidep"),"+")>0 then
				toxResult = toxResult&"TricyclicAntidep: "&objRS3("TricyclicAntidep")&"; "
				End If

				If Len(objRS3("Peth"))>0  then
				toxResult = toxResult&"PEth: "&objRS3("PEth")&"; "
				End If
                %>
                           <font size="-2" color="red"><i><%=objRS3("ResultDate")&" "&objRS3("UWResultDate")%><%if len(toxResult)>0 then response.write " "&toxResult&"<br>"%></i></font>

                 <%objRS3.MoveNext
					Loop
					objRS3.Close
			        Set objRS3 = Nothing%>
                            &nbsp;
                    </td>

                </tr>
                <%objRS1.MoveNext

				Loop

			objRS1.Close
			Set objRS1 = Nothing%>
    </table>

			<%		oConn.Close
					Set oConn = Nothing

					conn_mind.Close
					Set conn_mind = Nothing
					conn_mindh.Close
					Set conn_mindh = Nothing
    %>
   </td> </tr> </table>
</body>
</html>
