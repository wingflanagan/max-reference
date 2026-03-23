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
		
					<p>
					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS3
					Dim strSQL5
					Dim objRS2
					Dim objCmd3
					Dim objCmd2
					Dim strSQL3
					Dim objCmd1
					Dim objCmd
					Dim oConn
					Dim oRSA
					Dim oRS1
					Dim sqltextA
					Dim oRS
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
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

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
					
						
					
					
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "reportLWorksheet"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "ConfID"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					
					objParm.Value = Request.QueryString("Conf")
					
					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					
					Set objRS1 = Server.CreateObject("ADODB.Recordset")
					'Set the SQL string
					strSQL1 = "Select * from qPhysicians Where PatientID =" &Request.QueryString ("ID")&" and  Referring = '1' "
					'Open the recordset getting the patient details
					objRS1.Open strSQL1, oConn,1 , 3
					 Set objRS3 =  Server.CreateObject("ADODB.Recordset")
					  objRS3.Open "Select TalkToWhom from PreTxClinical where PatientID =" &Request.QueryString ("ID")&" order by TalkDate desc ", oConn, 1, 3


					%>
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
					<tr>
						<td><p><font face="Arial Black" color="#191995" size="+1">UWMC Liver Transplant Worksheet</font></td>
						<td align="right"></td>
					</tr>
					</table>
					
						<hr color="#191995">
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><b>NAME:</b> <%=objRS("Firstname")&" "&objRS("Middlename")&" "&objRS("Lastname")%></font> </td>
							<td><b>U#:</b> <%=objRS("HospitalNum")%></td>
							<td><b>DOB:</b> <%=objRS("DOB")%></td>
							<td><b>AGE:</b> <%=objRS("RecipientAge")%></td>
						</tr>
						
						<tr><td colspan="3"><b>ADDRESS: </b><%=objRS("Address")&", "&objRS("City")&", "&objRS("State")&", "&objRS("Zip")%></td>
						    <td><b>Gender:</b> <%=objRS("Gender")%></td></tr>
						
						<tr><td colspan="4"><b>REFERRING MD: </b><%If not objRS1.EOF then Response.write objRS1("FName")&" "&objRS1("LName")&", "&objRS1("Address1")&", "&objRS1("Address2")&", "&objRS1("City")&", "&objRS1("State")%></td></tr>
						<tr><td colspan="4"><b>HEP. ADVOCATE: </b><%If not objRS1.EOF then Response.write objRS1("FName")%></td></tr>
						<tr><td colspan="4"><b>SURGEON: </b><%If Len(objRS3("TalkToWhom"))>0 then response.write Right(objRS3("TalkToWhom"),Len(objRS3("TalkToWhom"))-InStr(objRS3("TalkToWhom")," "))%> &nbsp; </td></tr>
						
						<tr>
							<td><b>ABO:</b> <%=objRS("ABO")%></font> </td>
							<td><b>HEIGHT:</b> <%=objRS("cmHeight")%>cm.</td>
							<td><b>WEIGHT: </b><% If Len(objRS("kgWeight"))>0 then response.write Round(objRS("kgWeight"))%>kg.</td>
							<td><b>BMI:</b> <% If Len(objRS("BMI"))>0 then response.write Round(objRS("BMI"))%></td>
						</tr>
						</table>
						<hr />
                    
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td><b>Etiology: </b></td>
							<td><input type=checkbox onclick="return false" value="Yes" <% If objRS("Alcohol")="Yes" Then Response.Write "CHECKED"%>  name="txtAlcohol" >Alcohol</td>
							<td><input type=checkbox onclick="return false" value="Yes" <% If objRS("HepB")="Yes" Then Response.Write "CHECKED"%> name="txtHepB" >Hepatitis B</td>
							<td><input type=checkbox onclick="return false" value="Yes" <% If objRS("HepC")="Yes"   Then Response.Write "CHECKED"%>  name="txtHepC" >Hepatitis C</td>
							<td><input type=checkbox onclick="return false" value="Yes" <% If objRS("NAFLD")="Yes" Then Response.Write "CHECKED"%> name="txtNAFLD" >NAFLD</td>
							<td><input type=checkbox onclick="return false" value="Yes" <% If objRS("Cryptogenic")="Yes" Then Response.Write "CHECKED"%> name="txtCryptogenic" >Cryptogenic</td>
							<td >Other: <%=objRS("OtherEtiology")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr><td><b>Indication for OLT: </b></td>
							<td><input type=checkbox onclick="return false" value="Yes" <% If objRS("ESLD")="Yes" Then Response.Write "CHECKED"%> name="txtESLD" >ESLD</td>
							<td><input type=checkbox onclick="return false" value="Yes" <% If objRS("HCC")="Yes" Then Response.Write "CHECKED"%> name="txtHCC" >HCC</td>
							<td colspan="4">Other:<%=objRS("OtherIndication")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td ><b>Ascites: </b><%=objRS("Ascites")%></td>
							<td colspan="2"><b>Edema: </b><%=objRS("Edema")%></td>
							<td colspan="2"><b>Encephalopathy: </b> <%=objRS("Encephalopathy")%> </td>
							<td colspan="2"><b>Variceal bleeding: </b> <%=objRS("VaricealBleeding")%> </td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="7"><b>PMHX: </b> <%=objRS("PMHX")%> </td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="7"><b>PSHX: </b> <%=objRS("PSHX")%> </td>
						</tr>
					</table>
					
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr><td><b>Lab Date: </b> <%=objRS("LabDate")%></td>
							<td><b>Creat: </b> <%=objRS("Creat")%></td>
							<td><b>T.bili: </b> <%=objRS("Tbili")%></td>
							<td><b>Albumin: </b> <%=objRS("Albumin")%></td>
							<td><b>INR: </b> <%=objRS("INR")%></td>
							<td><b>MELD: </b> <%=objRS("MELD")%></td>
						
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td colspan="2"><b>24hr Creat Clearance: </b> <%=objRS("24CreatClear")%></td>
							<td><b>CTP: </b> <%=objRS("CTP")%></td>
						    <td><b>EBV: </b> <%=objRS("EBV")%></td>
							<td colspan="2"><b>Quantiferon: </b> <%=objRS("Quantiferon")%></td>
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td><b>HBsAg: </b> <%=objRS("HBsAg")%></td>
							<td><b>HBsAb: </b> <%=objRS("HBsAb")%></td>
							<td><b>HBcAb: </b> <%=objRS("HBcAb")%></td>
							<td colspan="2"><b>HCV gen: </b> <%=objRS("HCV")%><b>HCAb: </b> <%=objRS("HCAb")%></td>
							<td><b>CMV: </b> <%=objRS("CMV")%></td>
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td colspan="3"><b>ABG: </b> <%=objRS("ABG")%></td>
							<td colspan="3"><b>PFT: </b> <%=objRS("PFT")%></td>
						</tr>
						<tr><td><br /></td></tr>
					    <tr>
							<td ><b>ECHO: LV EF: </b> <%=objRS("LVEF")%>
							<td><b>%PASP: </b> <%=objRS("PASP")%>
							<td colspan="3"><b>mmHg Valvular lesions: </b> <%=objRS("ValvularLesions")%>
							<td><b>Shunts: </b> <%=objRS("Shunts")%>
							</td>
							</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>Other: </b> <%=objRS("EchOTHER")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>EKG: </b> <%=objRS("EKG")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="3"><b>STRESS: Type of test: </b> <%=objRS("StressTest")%> </td>
							<td colspan="3"><b>Interpretation: </b> <%=objRS("StressTestInterpretation")%></td>
						</tr>
						
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>CT/MRI: HCC </b> <%=objRS("HCCTest")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"> <%=objRS("HCCTestInterpretation")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="3"><b>Any thrombus: </b>  <%=objRS("Thrombus")%></td>
							<td colspan="3"><b>Other: </b> <%=objRS("OtherThrombus")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="3"><b>DENTAL: </b> <%=objRS("Dental")%></td>
							<td colspan="3"><b>DEXA: </b> <%=objRS("Dexa")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="2"><b>EGD: Eso Varices: </b> <%=objRS("EsoVarices")%></td>
							<td colspan="2"><b>Gastric Varices: </b> <%=objRS("GastricVarices")%></td>
						    <td colspan="2"><b>Other: </b> <%=objRS("OtherEGD")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="3"><b>COLONOSCOPY: Polyps: </b> <%=objRS("Polyps")%></td>
							<td colspan="3"><b>Other: </b> <%=objRS("OtherColonoscopy")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="2"><b>PAP: </b> <%=objRS("PAP")%></td>
							<td colspan="2"><b>MAMMO: </b> <%=objRS("MAMMO")%></td>
						    <td colspan="2"><b>Transvag. US: </b> <%=objRS("TransvagUS")%></td>
						</tr>
						<tr><td><br /></td></tr>
						<tr>
							<td colspan="6"><b>Vaccinations: </b> <%=objRS("Vaccinations")%></td>
						</tr>
						<tr><td><br /></td></tr>
						
						<tr>
							<td colspan="6"><b>Comments: </b> <%=objRS("Comments")%></td>
						</tr>
					</table>
					<hr>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%">
                    <tr><td>  </td>  
                    <td align="right"><i>Last Updated: <%=objRS("LastChange")%></td>
                    
                    </form>
                    </tr>
                    </table>
                    
				<%	'Close and dereference database objects
                    
					objRS1.Close
					Set objRS1 = Nothing

					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing
				
					objRS2.Close
		            Set objRS2 = Nothing
		            Set objParm2 = Nothing
		            Set objCmd2 = Nothing
		
					oConn.Close
					Set oConn = Nothing
			%>
					
	</body>

</html>

