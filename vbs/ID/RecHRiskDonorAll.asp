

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

					

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1
%>


				<td valign="top" width="597">




			<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
					<td><font color="#191995" size=3><b>List of All Recipients of Organs from PHS Increased Risk</b></font></td>
					</tr>
			</table>
        
            

			<%
			Set objRS = Server.CreateObject("ADODB.Recordset")
			if Request.QueryString("ORD")="PA" then
			objRS.Open "Select * From max_adm.listIDReviewHRD order by LastName ASC ", oConn, 1, 3
			Elseif Request.QueryString("ORD")="OR" then
			objRS.Open "Select * From max_adm.listIDReviewHRD order by Organ ASC ", oConn, 1, 3
			Elseif Request.QueryString("ORD")="DA" then
			objRS.Open "Select * From max_adm.listIDReviewHRD order by TxDate ASC", oConn, 1, 3
			Else
			objRS.Open "Select * From max_adm.listIDReviewHRD order by organ, TxDate ", oConn, 1, 3
			End If
			%>


			<form action="RecHRiskDonorAll.asp" method="post" name="frmUpdate">
			<Table border=1 cellpadding="0" cellspacing="0" width="100%">
				
				<th bgcolor="#dbdbdb">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorAll.asp_ORD=PA><font size="-1">Patient Name</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">UHospital Number</font></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorAll.asp_ORD=OR ><font size="-1">Organ</font></a></th>
				<th bgcolor="#dbdbdb"><font size="-1">
				<a target=_top href=<%=Session("max2Url")%>default.aspx?tab=inf&page=vbs/ID/RecHRiskDonorAll.asp_ORD=DA ><font size="-1">Tx Date</font></a></th>
				
			<%
				Do While not objRS.EOF
				
				    	MRN = "U" & Replace(objRS("HospitalNum"),"-","")
				    		

				%>
				<tr>
				
					<td align="center" width="40%">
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
					
					</tr>
				<%
					  
              
				objRS.MoveNext

				Loop%>


			<%

			objRS.Close
			Set objRS = Nothing%>
				</table>
				

					<%

					
					oConn.Close
					Set oConn = Nothing

					
					%>

					</p>

					</td>
			</tr>
		</table>
	</body>

</html>