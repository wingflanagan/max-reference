<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">


	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<p>

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRS5
					Dim objRS6
					Dim objRS1bis
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objRS1ter
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim objRS7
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
					Dim strSQL7
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim CalculCr
					Dim CalculBil
					Dim patno
					Dim CalculINR
					Dim tatyana
					Dim conn_mind
					Dim ISReviewer
					Dim note
					dim npi1
					npi1 = 0
					dim npi2
					npi2 = 0
					Dim datedisplay
					dim npi3
					Dim objRSNC
					npi3 = 0
					dim npi4
					npi4 = 0
					Dim MindRS
					Dim MindRS1
					Dim adVarChar
					Dim UserRSLung
					Dim UserRSHeart
					Dim adDate
					Dim istep
					Dim jstep
					Dim objRSU
					Dim AuthReviewID
					AuthReviewID=""
					Dim MindRSTest
					DIm objRSTest
					Dim UserRS1
					Dim sql
					Dim result
					Dim labDate
					Dim testname
					Dim UserRS
					Dim UserNC
					Dim myMail
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Function newstrAnd(str)
					newstrAnd = Replace(replace(Replace(str, "&quot;" , "''"), "&", " and "), "#", "Number ")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					 Server.ScriptTimeout = 180

					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

					adCmdText = 1

										
%>

				
			<br><center><font size=+2>All Solid Organs - Coronavirus POS <br>Results between <%=Request.Form("txtStart") %> and <%=Request.Form("txtEnd") %></font></center>
			<br /><br />

            <%
             Set objRS1 = Server.CreateObject("ADODB.Recordset")
			objRS1.Open "Select * From max_adm.qIDReviewAllOrganCoronavirus where (Result like 'Detected%' or Result like 'Inconclusive%' or Result like 'Positive') and (CollectDate between '"&Request.Form("txtStart")&"' and '"&Request.Form("txtEnd")&"') order by  CollectDate , LastName " , oConn, 1, 3
            
			%>

				
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
			 
				<th bgcolor="#dbdbdb"><font size="-1">Patient Name</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">U Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Current Status</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Tx Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Collect Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Update Date</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Site/Test</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">Result</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">Reviewed By</font></th>

			<%
				objRS1.MoveFirst
				Do While not objRS1.EOF

				patno = "U" & Replace(objRS1("HospitalNum"),"-","")

				Set objRS4 = Server.CreateObject("ADODB.Recordset")
				
				if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then
				objRS4.Open "Select TxDate from LungTransplants Where PatientID =" &objRS1("PatientID")&" order by TxDate desc ", oConn,1 , 3
				
				Elseif objRS1("Organ")="Heart" then
				objRS4.Open "Select TxDate from HeartTransplants Where PatientID =" &objRS1("PatientID")&" order by TxDate desc ", oConn,1 , 3
				
				Else
				objRS4.Open "Select TxDate from Transplants Where PatientID =" &objRS1("PatientID")&" order by TxDate desc ", oConn,1 , 3
				
				End if


				Set objRS7 = Server.CreateObject("ADODB.Recordset")
				strSQL7 = "Select TxDate from dbo.PatientDemographic INNER JOIN dbo.PreviousTX ON dbo.PatientDemographic.PatientID = dbo.PreviousTX.PatientID WHERE  PatientType = 'Outside Tx'  AND dbo.PreviousTX.PatientID =" &objRS1("PatientID")&"   "
				objRS7.Open strSQL7, oConn,1 , 3%>

				<tr>
				   
					<td align="center" width="14%"><font size="-1"><%=objRS1("Lastname")&", "&objRS1("Firstname")%></font></td>
					<td align="center" width="6%"><font size="-1"><%=objRS1("HospitalNum")%></font>&nbsp;</td>
					 <%  if objRS1("Organ")="Lung" or objRS1("Organ")="Lung&Heart" then%>
					<td align="center" width="14%"><font size="-1"><%=objRS1("LungPatientStatus")%></font>&nbsp;</td>
					<%elseif objRS1("Organ")="Heart" then %>
					<td align="center" width="14%"><font size="-1"><%=objRS1("HeartPatientStatus")%></font>&nbsp;</td>
					<%else %>
					<td align="center" width="14%"><font size="-1"><%=objRS1("PatientStatus")%></font>&nbsp;</td>
					<%end if %>
					<td align="center"><font size="-1"><%if not objRS4.EOF then response.write objRS4("TxDate")%><%If objRS1("PatientType")="Outside Tx" and not objRS7.EOF then Response.write objRS7("TxDate")%></font>&nbsp;</td>
					<td align="center"><font size="-1"><%=objRS1("Organ")%></font>&nbsp;</td>
					<td align="center"><font size="-1"><%=objRS1("CollectDate")%></font>&nbsp;</td>
					<td align="center"><font size="-1"><%=objRS1("CultureDate")%></font></td>
					<td align="center" width="14%"><font size="-1"><%=objRS1("Site")%></font>&nbsp;</td>
					<td align="center"><font size="-1"><%=Left(objRS1("Result"),100)%></font>&nbsp;</td>
                    <td align="center"><font size="-1"><%=objRS1("ReviewedBy")%></font>&nbsp;</td>               
				</tr>
			    <%
			       
			    
					objRS4.Close
					Set objRS4 = Nothing
					objRS7.Close
					Set objRS7 = Nothing
					
				objRS1.MoveNext
				Loop

			objRS1.Close
			Set objRS1 = Nothing%>
				</table>


			<%				
					oConn.Close
					Set oConn = Nothing

					%>

					</p>
	</body>

</html>


