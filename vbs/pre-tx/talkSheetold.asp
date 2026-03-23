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
					Dim objRS1
					Dim objRS4
					Dim strSQL5
					Dim objRS5
					Dim objRS3
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim strSQL3
					Dim objCmd1
					Dim oConn
					Dim oRSA
					Dim sqltextA
					Dim oRSB
					Dim sqltextB
					Dim oRSBW
					Dim sqltextBW
					Dim oRSDR
					Dim sqltextDR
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

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

	Dim RecordReferralID
	If Len(Request.QueryString("Referral"))>0 then
	RecordReferralID=Request.QueryString("Referral")
	Else
	RecordReferralID=Request.form("txtRefID")
	End IF	

	Set objRS4 =  Server.CreateObject("ADODB.Recordset")
	
	objRS4.Open "Select  Organ, PatientType  from qInitialContact where ReferralID=" &RecordReferralID&" ", Oconn, 1, 3
	


' *******************************************************************************************************
' * Step1: Display the activation sheet for liver recipient
' *******************************************************************************************************
		If objRS4("PatientType")="Tx Patient" and objRS4("Organ")="Liver" Then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qSurgeonLTalk"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
						
					%>
						<p><font face="Arial Black" color="#191995" ><%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &"U"&objRS("HospitalNum")%></font>
						<br><font face="Arial Black" color="#191995" >Age: </b><%=objRS("PatientAge")%>, Gender: </b> <%=objRS("Gender")%></font>
						<br><font face="Arial Black" color="#191995" >UWMC Transplant Program - Outpatient Record</font>
						<br><font face="Arial Black" color="#191995" >Surgeon Evaluation Note: Liver Transplantation</font>
						<br><font face="Arial Black" color="#191995" >Date/Time: <%=objRS("TalkDate")&" "&objRS("TalkTime")%></font>
						<br><font face="Arial Black" color="#191995" >MAX Clinic Note authenticated by <%=objRS("TalkAuthenticatedBy")&" on "&objRS("TalkAuthenticatedDate")%></font>
						<hr color="#191995">
				
										
						<br><b>Primary diagnosis: </b><%=objRS("PrimDx")&" "& objRS("PrimDxSpecify")%>
						<br><b>Other diagnosis: </b><%=objRS("SecDx")&" "& objRS("SecDxSpecify")%>, <%=objRS("OtherDx")%>
						
						<br>
						<br>Today, I spent <%=objRS("TalkMinutes")%> minutes discussing liver transplantation and organ allocation with <%=objRS("FirstName")&" "& objRS("LastName")%> 	
						<%If objRS("SpouseatTalk") then response.write " and spouse, "&objRS("SpouseTalk")%>				
						<%If objRS("MotheratTalk") then response.write " and mother, "&objRS("MotherTalk")%>				
						<%If objRS("FatheratTalk") then response.write " and father, "&objRS("FatherTalk")%>				
						<%If objRS("SonatTalk") then response.write " and son(s), "&objRS("SonTalk")%>				
						<%If objRS("DaughteratTalk") then response.write " and daughter(s), "&objRS("DaughterTalk")%>				
						<%If objRS("InterpretatTalk") then response.write " and interpreter, "&objRS("InterpretTalk")%>	
						<%If objRS("OtheratTalk") then response.write " and other(s), "&objRS("OtherTalk")%>.				
						
						<br>
						<br>We discussed complications of liver transplantation including
						<%If objRS("LiverBleeding") then response.write " bleeding"%>				
						<%If objRS("HepVeinStenThromb") then response.write ", hepatic vein stenosis/thrombosis"%>				
						<%If objRS("HepArtStenThromb") then response.write ", hepatic artery stenosis/thrombosis"%>				
						<%If objRS("PortVeinStenThromb") then response.write ", portal vein stenosis/thrombosis"%>				
						<%If objRS("BileDuctLeak") then response.write ", bile duct leaking/stenosis"%>				
						<%If objRS("LiverReoperation") then response.write ", re-operation/interventional radiology"%>				
						<%If objRS("LiverBiopsies") then response.write ", biopsies and possible complications"%>				
						<%If objRS("NonFunctLiver") then response.write ", primary non-function of the liver"%>				
						<%If objRS("RecLiverDisease") then response.write ", recurrence of original liver disease"%>				
						<%If objRS("UseBowelComplicat") then response.write ", possible use of bowel/complications"%>				
						<%If Len(objRS("OtherLTxComplications"))>0 then response.write ", other("&objRS("OtherLTxComplications")&")"%>.			
						
						<br>
						<br>We discussed complications of immunosuppressive medication including
						<%If objRS("ImmunoSideEffects") then response.write " side effects"%>				
						<%If objRS("ImmunoRejection") then response.write ", rejection/treatment"%>				
						<%If objRS("ImmunoInfection") then response.write ", infection"%>				
						<%If objRS("ImmunoCancer") then response.write ", cancer"%>				
						<%If objRS("ImmunoNonCompliance") then response.write ", non-compliance"%>				
						<%If Len(objRS("OtherImmunoComplications"))>0 then response.write ", other("&objRS("OtherImmunoComplications")&")"%>.			
						<br>
						<br>We also discussed complication of major surgery including
						<%If objRS("SurgWoundHealing") then response.write " poor wound healing/dehiscence and other problems"%>				
						<%If objRS("SurgCardiac") then response.write ", cardiac problems"%>				
						<%If objRS("SurgAnesthetic") then response.write ", anesthetic"%>				
						<%If objRS("SurgStroke") then response.write ", stroke and other neurological problems"%>				
						<%If objRS("SurgLung") then response.write ", lung problems/pulmonary embolus"%>				
						<%If objRS("SurgNutritional") then response.write ", nutritional"%>				
						<%If objRS("SurgDeath") then response.write ", death"%>				
						<%If Len(objRS("OtherSurgComplications"))>0 then response.write ", other("&objRS("OtherSurgComplications")&")"%>.			
						<br>
						<br>We discussed donor allocation issues including
						<%If objRS("DonorUNOSPolicy") then response.write " UNOS policy of organ allocation"%>				
						<%If objRS("DonorTypes") then response.write ", types of donors"%>				
						<%If objRS("DonorInfections") then response.write ", donor acquired infections"%>				
						<%If objRS("DonorMalignancy") then response.write ", donor acquired malignancy"%>				
						<%If Len(objRS("OtherDonorIssues"))>0 then response.write ", other("&objRS("OtherDonorIssues")&")"%>.			
						<br>
						<%If objRS("AcceptNoRiskDonor")="1" or objRS("AcceptHCV")="1" or objRS("AcceptHBcAb")="1" or objRS("AcceptExtCorpLiver")="1" or objRS("AcceptSegmentalLiver")="1" or objRS("AcceptExtendedLiver")="1" or objRS("AcceptCardiacDeath")="1" then%>
						<br>The patients desires to use the following type of donor organs
						<%If objRS("AcceptNoRiskDonor")="1" then response.write ", accept only donor with no known risk"%>				
						<%If objRS("AcceptHCV")="1" then response.write ", accept an HCV antibody positive donor"%>				
						<%If objRS("AcceptHBcAb")="1" then response.write ", accept an Hep B core antibody positive donor"%>				
						<%If objRS("AcceptExtCorpLiver")="1" then response.write ", accept an extra corporeal liver"%>				
						<%If objRS("AcceptSegmentalLiver")="1" then response.write ", accept a segmental liver"%>				
						<%If objRS("AcceptExtendedLiver")="1" then response.write ", accept an extended donor liver"%>				
						<%If objRS("AcceptCardiacDeath")="1" then response.write ", accept a donor after cardiac death"%>.				
						<%End If%>
						
						<%If objRS("AcceptNoRiskDonor")="Pending" or objRS("AcceptHCV")="Pending" or objRS("AcceptHBcAb")="Pending" or objRS("AcceptExtCorpLiver")="Pending" or  objRS("AcceptSegmentalLiver")="Pending" or objRS("AcceptExtendedLiver")="Pending" or objRS("AcceptCardiacDeath")="Pending" then%>
						<br>The patient's decision is pending for the following type of donor organs
						<%If objRS("AcceptNoRiskDonor")="Pending" then response.write ", accept only donor with no known risk"%>				
						<%If objRS("AcceptHCV")="Pending" then response.write ", accept an HCV antibody positive donor"%>				
						<%If objRS("AcceptHBcAb")="Pending" then response.write ", accept an Hep B core antibody positive donor"%>				
						<%If objRS("AcceptExtCorpLiver")="Pending" then response.write ", accept an extra corporeal liver"%>				
						<%If objRS("AcceptSegmentalLiver")="Pending" then response.write ", accept a segmental liver"%>				
						<%If objRS("AcceptExtendedLiver")="Pending" then response.write ", accept an extended donor liver"%>				
						<%If objRS("AcceptCardiacDeath")="Pending" then response.write ", accept a donor after cardiac death"%>.
						<%End If%>				
						<br>
						<br>
						<%If objRS("QuestionAnswered")="1" Then %>
						I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time.
						<%Else%>
						I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time.
						<%End If%>
						<br><br>
						<br>Evaluation done by <%=objRS("TalkToWhom")%>.
						<br>
						<br>
					

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
	
					

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
' *******************************************************************************************************
' * Step1: Display the activation sheet for KP recipient
' *******************************************************************************************************
	Elseif objRS4("PatientType")="Tx Patient" and ( objRS4("Organ")="Kidney" or objRS4("Organ")="Kidney&Pancreas" or objRS4("Organ")="Kidney&Pancreas Islet" or objRS4("Organ")="Pancreas" or objRS4("Organ")="Pancreas Islet" ) Then
					
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qSurgeonKPTalk"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
						
					%>
						<p><font face="Arial Black" color="#191995" ><%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &"U"&objRS("HospitalNum")%></font>
						<br><font face="Arial Black" color="#191995" >Age: </b><%=objRS("PatientAge")%>, Gender: </b> <%=objRS("Gender")%></font>
						<br><font face="Arial Black" color="#191995" >UWMC Transplant Program - Outpatient Record</font>
						<br><font face="Arial Black" color="#191995" >Surgeon Evaluation Note: <%=objRS("Organ")%> Transplantation</font>
						<br><font face="Arial Black" color="#191995" >Date/Time: <%=objRS("TalkDate")&" "&objRS("TalkTime")%></font>
						<br><font face="Arial Black" color="#191995" >MAX Clinic Note authenticated by <%=objRS("TalkAuthenticatedBy")&" on "&objRS("TalkAuthenticatedDate")%></font>
						<hr color="#191995">
				
										
						<b>Diagnosis: </b><%=objRS("KPrimDx")&" "& objRS("KPrimDxSpecify")&" "&objRS("PPrimDx")&" "& objRS("PPrimDxSpecify")%>, <%=objRS("OtherDx")%>
						
						<br>
						<br>Today, I spent <%=objRS("TalkMinutes")%> minutes discussing <%=objRS("Organ")%> Transplantation and organ allocation with <%=objRS("FirstName")&" "& objRS("LastName")%> 	
						<%If objRS("SpouseatTalk") then response.write " and spouse, "&objRS("SpouseTalk")%>				
						<%If objRS("MotheratTalk") then response.write " and mother, "&objRS("MotherTalk")%>				
						<%If objRS("FatheratTalk") then response.write " and father, "&objRS("FatherTalk")%>				
						<%If objRS("SonatTalk") then response.write " and son(s), "&objRS("SonTalk")%>				
						<%If objRS("DaughteratTalk") then response.write " and daughter(s), "&objRS("DaughterTalk")%>				
						<%If objRS("InterpretatTalk") then response.write " and interpreter, "&objRS("InterpretTalk")%>	
						<%If objRS("OtheratTalk") then response.write " and other(s), "&objRS("OtherTalk")%>.				
						<br>
						<%if objRS("Organ")="Kidney" or objRS("Organ")="Kidney&Pancreas" or objRS("Organ")="Kidney&Pancreas Islet" then%>
						<br>We discussed complications of kidney transplantation including
						<%If objRS("KidneyBleeding") then response.write " bleeding"%>				
						<%If objRS("RenalVeinStenThromb") then response.write ", renal vein stenosis/thrombosis"%>				
						<%If objRS("RenalArtStenThromb") then response.write ", renal artery stenosis/thrombosis"%>				
						<%If objRS("UreterLeakSten") then response.write ", ureter leaking/stenosis/stricture"%>				
						<%If objRS("CentralVeinAccess") then response.write ", central venous access"%>				
						<%If objRS("KidneyReoperation") then response.write ", re-operation/interventional radiology"%>				
						<%If objRS("KidneyBiopsies") then response.write ", biopsies and possible complications"%>				
						<%If objRS("NonFunctKidney") then response.write ", kidney non-function/delayed"%>				
						<%If objRS("RecKidneyDisease") then response.write ", recurrence of original kidney disease"%>				
						<%If objRS("Hematoma") then response.write ", hematoma/seroma/lymphocele"%>				
						<%If Len(objRS("OtherKTxComplications"))>0 then response.write ", other("&objRS("OtherKTxComplications")&")"%>.
						<%End If%>			
						<%if objRS("Organ")="Pancreas" or objRS("Organ")="Pancreas Islet" or objRS("Organ")="Kidney&Pancreas" or objRS("Organ")="Kidney&Pancreas Islet" then%>
						<br>We discussed complications of pancreas transplantation including
						<%If objRS("PancreasBleeding") then response.write " bleeding"%>				
						<%If objRS("VeinStenThromb") then response.write ", venous stenosis/thrombosis"%>				
						<%If objRS("ArtStenThromb") then response.write ", arterial stenosis/thrombosis"%>				
						<%If objRS("BladderLeakSten") then response.write ", bladder drainage and leaking/stenosis"%>				
						<%If objRS("BowelLeak") then response.write ", bowel leaking/obstruction/internal hernia"%>				
						<%If objRS("PancreasReoperation") then response.write ", re-operation/interventional radiology"%>				
						<%If objRS("PancreasBiopsies") then response.write ", biopsies and possible complications"%>				
						<%If objRS("NonFunctPancreas") then response.write ", non-function/delayed of the pancreas"%>				
						<%If objRS("GraftPancreatitis") then response.write ", graft pancreatitis"%>				
						<%If objRS("GIBleeding") then response.write ", GI bleeding"%>				
						<%If objRS("HematomaWoundInf") then response.write ", hematoma and wound drainage/infection"%>				
						<%If Len(objRS("OtherPTxComplications"))>0 then response.write ", other("&objRS("OtherPTxComplications")&")"%>.			
						<%end If%>

						<br>
						<br>We discussed complications of immunosuppressive medication including
						<%If objRS("ImmunoSideEffects") then response.write " side effects"%>				
						<%If objRS("ImmunoRejection") then response.write ", rejection/treatment"%>				
						<%If objRS("ImmunoInfection") then response.write ", infection"%>				
						<%If objRS("ImmunoCancer") then response.write ", cancer"%>				
						<%If objRS("ImmunoNonCompliance") then response.write ", non-compliance"%>				
						<%If Len(objRS("OtherImmunoComplications"))>0 then response.write ", other("&objRS("OtherImmunoComplications")&")"%>.			
						<br>
						<br>We also discussed complication of major surgery including
						<%If objRS("SurgWoundHealing") then response.write " poor wound healing/dehiscence and other problems"%>				
						<%If objRS("SurgCardiac") then response.write ", cardiac problems"%>				
						<%If objRS("SurgAnesthetic") then response.write ", anesthetic"%>				
						<%If objRS("SurgStroke") then response.write ", stroke and other neurological problems"%>				
						<%If objRS("SurgDeath") then response.write ", death"%>				
						<%If Len(objRS("OtherSurgComplications"))>0 then response.write ", other("&objRS("OtherSurgComplications")&")"%>.			
						<br>
						<br>We discussed donor allocation issues including
						<%If objRS("DonorUNOSPolicy") then response.write " UNOS policy of organ allocation"%>				
						<%If objRS("DonorTypes") then response.write ", types of donors"%>				
						<%If objRS("DonorInfections") then response.write ", donor acquired infections"%>				
						<%If objRS("DonorMalignancy") then response.write ", donor acquired malignancy"%>				
						<%If Len(objRS("OtherDonorIssues"))>0 then response.write ", other("&objRS("OtherDonorIssues")&")"%>.			
						<br>
						<%If objRS("AcceptNoRiskDonor")="1" or objRS("AcceptHCV")="1" or objRS("AcceptHBcAb")="1" or objRS("AcceptExtCorpKP")="1" or objRS("AcceptEnbloc")="1" or objRS("AcceptExtendedKP")="1" or objRS("AcceptCardiacDeath")="1" then%>
						<br>The patient desires to use the following type of donor organs
						<%If objRS("AcceptNoRiskDonor")="1" then response.write ", accept only donor with no known risk"%>				
						<%If objRS("AcceptHCV")="1" then response.write ", accept an HCV antibody positive donor"%>				
						<%If objRS("AcceptHBcAb")="1" then response.write ", accept an Hep B core antibody positive donor"%>				
						<%If objRS("AcceptExtCorpKP")="1" then response.write ", accept an extra corporeal organ"%>				
						<%If objRS("AcceptExtendedKP")="1" then response.write ", accept an extended donor"%>				
						<%If objRS("AcceptCardiacDeath")="1" then response.write ", accept a donor after cardiac death"%>				
						<%If objRS("AcceptEnbloc")="1" then response.write ", accept an enbloc renal transplant"%>.				
						<%End If%>
					
						<%If objRS("AcceptNoRiskDonor")="Pending" or objRS("AcceptHCV")="Pending" or objRS("AcceptHBcAb")="Pending" or objRS("AcceptExtCorpKP")="Pending" or objRS("AcceptEnbloc")="Pending" or objRS("AcceptExtendedKP")="Pending" or objRS("AcceptCardiacDeath")="Pending" then%>
						<br>The patient's decision is pending for the following type of donor organs
						<%If objRS("AcceptNoRiskDonor")="Pending" then response.write ", accept only donor with no known risk"%>				
						<%If objRS("AcceptHCV")="Pending" then response.write ", accept an HCV antibody positive donor"%>				
						<%If objRS("AcceptHBcAb")="Pending" then response.write ", accept an Hep B core antibody positive donor"%>				
						<%If objRS("AcceptExtCorpKP")="Pending" then response.write ", accept an extra corporeal organ"%>				
						<%If objRS("AcceptExtendedKP")="Pending" then response.write ", accept an extended donor"%>				
						<%If objRS("AcceptCardiacDeath")="Pending" then response.write ", accept a donor after cardiac death"%>			
						<%If objRS("AcceptEnbloc")="Pending" then response.write ", accept an enbloc renal transplant"%>.			
						<%End If%>				
						
						<% If Len(objRS("MaxHLAMismatchABDR"))>0 or Len(objRS("MaxHLAMismatchAB"))>0 or Len(objRS("MaxHLAMismatchADR"))>0 or Len(objRS("MaxHLAMismatchBDR"))>0 or Len(objRS("MaxHLAMismatchA"))>0 or Len(objRS("MaxHLAMismatchB"))>0 or Len(objRS("MaxHLAMismatchDR"))>0 Then%>
						The patient accepts the maximum number
						<% If Len(objRS("MaxHLAMismatchABDR"))>0 then response.write ", "&objRS("MaxHLAMismatchABDR")&" of HLA ABDR mismatches"%>
						<% If Len(objRS("MaxHLAMismatchAB"))>0 then response.write ", "&objRS("MaxHLAMismatchAB")&" of HLA AB mismatches"%>
						<% If Len(objRS("MaxHLAMismatchADR"))>0 then response.write ", "&objRS("MaxHLAMismatchADR")&" of HLA ADR mismatches"%>
						<% If Len(objRS("MaxHLAMismatchBDR"))>0 then response.write ", "&objRS("MaxHLAMismatchBDR")&" of HLA BDR mismatches"%>
						<% If Len(objRS("MaxHLAMismatchA"))>0 then response.write ", "&objRS("MaxHLAMismatchA")&" of HLA A mismatches"%>
						<% If Len(objRS("MaxHLAMismatchB"))>0 then response.write ", "&objRS("MaxHLAMismatchB")&" of HLA B mismatches"%>
						<% If Len(objRS("MaxHLAMismatchDR"))>0 then response.write ", "&objRS("MaxHLAMismatchDR")&" of HLA DR mismatches"%>.
						<%end If%>
						<br>
						<br>
						<%If objRS("QuestionAnswered")="1" Then %>
						I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time.
						<%Else%>
						I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time.
						<%End If%>
						<br>
						<br>Evaluation done by <%=objRS("TalkToWhom")%>.
					
					

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
	
					

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

' *******************************************************************************************************
' * Step3: Display the activation sheet for living donor
' *******************************************************************************************************
		Elseif objRS4("PatientType")="Donor" then
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qSurgeonDonorTalk"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
						
					%>
						<p><font face="Arial Black" color="#191995" ><%=objRS("LastName")&", "& objRS("FirstName")&" "&objRS("MiddleName") &"U"&objRS("HospitalNum")%></font>
						<br><font face="Arial Black" color="#191995" >Age: </b><%=objRS("PatientAge")%>, Gender: </b> <%=objRS("Gender")%></font>
						<br><font face="Arial Black" color="#191995" >UWMC Transplant Program - Outpatient Record</font>
						<br><font face="Arial Black" color="#191995" >Surgeon Evaluation Note: Living Kidney Donation</font>
						<br><font face="Arial Black" color="#191995" >Date/Time: <%=objRS("TalkDate")&" "&objRS("TalkTime")%></font>
						<br><font face="Arial Black" color="#191995" >MAX Clinic Note authenticated by <%=objRS("TalkAuthenticatedBy")&" on "&objRS("TalkAuthenticatedDate")%></font>
						<hr color="#191995">
				
										
						<br>
						<br>Today, I spent <%=objRS("TalkMinutes")%> minutes discussing living kidney donation with <%=objRS("FirstName")&" "& objRS("LastName")%> 	
						<%If objRS("SpouseatTalk") then response.write " and spouse, "&objRS("SpouseTalk")%>				
						<%If objRS("MotheratTalk") then response.write " and mother, "&objRS("MotherTalk")%>				
						<%If objRS("FatheratTalk") then response.write " and father, "&objRS("FatherTalk")%>				
						<%If objRS("SonatTalk") then response.write " and son(s), "&objRS("SonTalk")%>				
						<%If objRS("DaughteratTalk") then response.write " and daughter(s), "&objRS("DaughterTalk")%>				
						<%If objRS("InterpretatTalk") then response.write " and interpreter, "&objRS("InterpretTalk")%>	
						<%If objRS("OtheratTalk") then response.write " and other(s), "&objRS("OtherTalk")%>.				
						<br>
						<br>We discussed the different surgical procedures including
						<%If objRS("ProcLapHandAssisted") then response.write " laparoscopic hand-assisted"%>				
						<%If objRS("ProcOpen") then response.write ", open"%>				
						<%If objRS("ProcConversion") then response.write ", need for conversion to open"%>.				
						
						<br>
						<br>We discussed complications of living kidney donation including
						<%If objRS("ComplicationBleeding") then response.write " bleeding/transfusion"%>				
						<%If objRS("ComplicationNerveInj") then response.write ", positioning and nerve injuries"%>				
						<%If objRS("ComplicationInjury") then response.write ", injury to bowel/liver/spleen"%>				
						<%If objRS("ComplicationThermalInj") then response.write ", thermal injury"%>				
						<%If objRS("ComplicationAirEmbolism") then response.write ", air embolism"%>				
						<%If objRS("ComplicationIleusObst") then response.write ", ileus and bowel obstruction"%>				
						<%If objRS("ComplicationInfarction") then response.write ", testicular pain and infarction"%>				
						<%If objRS("ComplicationParaesthesia") then response.write ", paraesthesia and pain"%>				
						<%If objRS("ComplicationDelay") then response.write ", delayed/non-function of the kidney"%>				
						<%If Len(objRS("OtherComplications"))>0 then response.write ", other("&objRS("OtherComplications")&")"%>.			
						
						<br>
						<br>We also discussed complication of major surgery including
						<%If objRS("SurgWoundHealing") then response.write " poor wound healing and other problems"%>				
						<%If objRS("SurgCardiac") then response.write ", cardiac problems"%>				
						<%If objRS("SurgAnesthetic") then response.write ", anesthetic complications"%>				
						<%If objRS("SurgStroke") then response.write ", stroke and other neurological problems"%>				
						<%If objRS("SurgLung") then response.write ", lung problems/pulmonary embolus"%>				
						<%If objRS("SurgDeath") then response.write ", death"%>				
						<%If objRS("SurgInfection") then response.write ", infections/urinary tract/wound"%>				
						<%If Len(objRS("OtherSurgComplications"))>0 then response.write ", other("&objRS("OtherSurgComplications")&")"%>.			
						<br>
						<br>We discussed the need to maintain a healthy life style including
						<%If objRS("LifeStyleImmediate") then response.write " immediate attention: UTI/flank pain"%>				
						<%If objRS("LifeStyleSport") then response.write ", contact sports"%>				
						<%If objRS("LifeStyleRenal") then response.write ", renal failure"%>				
						<%If objRS("LifeStyleVisits") then response.write ", regular health visits"%>				
						<%If objRS("LifeStyleMeds") then response.write ", nephrotoxic medications"%>				
						<%If Len(objRS("OtherLifeStyle"))>0 then response.write ", other("&objRS("OtherLifeStyle")&")"%>.			
						<br>
						<br>
						<br>
						<%If objRS("QuestionAnswered")="1" Then %>
						I answered all their questions to their satisfaction but not all complications that might occur can be discussed at this time.
						<%Else%>
						I did not answer all their questions to their satisfaction and not all complications that might occur can be discussed at this time.
						<%End If%>
						<br><br>
						<br>Evaluation done by <%=objRS("TalkToWhom")%>.
						<br>
						<br>
						<br>
						<br>
						<br>
						<br>
					

					<Table border=0 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td width="93%" valign="bottom">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%" frame="above">
								<tr>
								<td width="40%" >PT. NO. <font size=+1><%=objRS("HospitalNum")%></font>
								<br><br><br>
								<br>NAME <font size=+1><%=objRS("FirstName")&" "& objRS("LastName")%></font>
								<br><br><br>
								<br>DOB <font size=+1><%=objRS("DOB")%></font>
								</td>
								<td width="60%"><font size=-1><b>University of Washington Academic Medical Center</b></font>
								<br><font size=-2>Harborview Medical Center - UW Medical Center
								<br>University of Washington Physicians
								<br>Seattle, Washington</font>
								<br><b>Transplant Services Progress Note</b>
								<br>
								<br><font size=+2><center>*U0000*</center></font>
								<br><font size=-2><center>* U 0 0 0 0 *</center></font>
								<br></td>
								</tr>
								</table>
								</td>
								<td width="2%"></td>
								<td width="5%">
								<Table border=1 cellpadding="0" cellspacing="0" width="100%">
								<tr>
								<td><center>P
								<br>R
								<br>O
								<br>G
								<br>R
								<br>E
								<br>S
								<br>S
								<br>-
								<br><b>B</b>
								<br><b>L</b>
								<br><b>U</b>
								<br><b>E</b></td></tr>
								</table>
								</td>
								</tr>
								</table>
	
					

				<%	'Close and dereference database objects

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing



	End If
					objRS4.Close
					Set objRS4 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
