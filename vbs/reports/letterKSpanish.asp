<%Option Explicit%>
<!--#INCLUDE VIRTUAL="/vbs/functions.asp"-->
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
					Dim objRS3
					Dim objCmd3
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim icounter
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim objUser
					Dim patno
					Dim note
					Dim adParamInput

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Set objUser=Server.CreateObject("ADODB.recordset")
					Set objUser = oConn.Execute("SELECT EmployFName, EmployLName, Prefixe, Fax, Phone, Title  FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")
					

' *******************************************************************************************************
' * Step1: Display the spanish letter for Tx Service Info
' *******************************************************************************************************
					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "LetterPatient"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")


					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute

					If not objRS.EOF then%>
						</p>
					    <table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr><td width="30%" align=right><img src="SmallUWMedicine_UnivWaMedCntr_blk.jpg"></td>
						    <td width="70%"></td>
											
						</tr>
						</table>
						<br><hr>
						<p>
						
					<%If objRS("Organ")="Liver" then%>

					<%Else
					
					      note = "<html>"
						note = note &FormatDateTime(Date,1)
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"&objRS("FirstName")&" "& objRS("LastName")
						note = note &"<br>"&objRS("Address")&" "&objRS("Address2")
						note = note &"<br>"&objRS("City")&", "&objRS("State")&"  "&objRS("Zip")&" "&objRS("Zipext")
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>"
						note = note &"<br>Dear "
						If objRS("Gender")="M" then 
						note = note &"Mr. " 
						elseif objRS("Gender")="F" then  
						note = note &"Ms. "
						end If
						note = note &objRS("LastName")&","
						note = note &"<br>"
						note = note &"<p>"	
					
					     Set objRS3 =  Server.CreateObject("ADODB.Recordset")
						objRS3.Open "Select FullName  from Attendings where UPIN = '"&objRS("ClinicSurgeonUPIN")&"' ", Oconn, 1, 3
						
						
						note = note &"<br>Esta es una carta de confirmación de su cita para una evaluación de transplante.  Antes de su cita, por favor leer el manual adjunto y completar el formulario de datos demográficos.  Por favor enviarnos el formulario de datos demográficos completado lo antes posible y traer todos estos materiales con usted el día de su cita.  Adicionalmente, usted necesitará revisar los cuatro documentos requeridos para el programa y estar preparado para firmar estos documentos cuando venga a la clínica.  Le alentamos a traer a su persona de apoyo principal (esposo/compañero/amigo y/o familiar) a esta cita. <b>Para conocer la dirección del Centro Médico de la UW, por favor ver la sección llamada 'Mapas y Direcciones' en el folleto adjunto.</b>"
						note = note &"<br>"
						note = note &"<br>EDUCACION DE TRANSPLANT: Usted debe ver el video de trasplante de riñón y páncreas de educación al paciente.  Por favor asegurarse que su persona de apoyo principal lo vea también."
					    note = note &"<br />"
					    note = note &"<br />CITA EN LA CLINICA: Su cita en la clínica está programada para el <b><u>"&FormatDateTime(objRS("ClinicAppointDate"),1)&" a las "&objRS("ClinicAppointStart")&" con el Dr. "&objRS3("FullName")&"</b></u> en la Clínica de Servicios de Trasplante del hospital principal en el Centro Médico de la Universidad de Washington. La clínica de Especialidades Médicas se encuentra en la 3 ª planta (planta baja) del centro médico al lado de Farmacia y Drenaje de la sangre. Por favor programe su tiempo para estar aquí hasta las "&objRS("ClinicAppointEnd")&". Se le anima a traer cualquier persona que pudiera ser donante en vida a esta cita."   
					    note = note &"<br />"
					    note = note &"<br />Por favor llame al departamento de Registración al 206-598-4388 entre las horas de 8 am a 5 pm de  lunes a viernes, para actualizar su información acerca de seguro médico en nuestros archivos. Por favor tenga su tarjeta de seguro médico en su mano cuando llame. Usted podrá  pedir al personal de  pre- Registro connectarle con un interprete por teléfono, o también podrá  llamar primero al departamento de intérpretes al 206-598-4425 para ayudarle a communicarse con la oficina de pre-Registro."
					    note = note &"<br />"
					    note = note &"<br />Fumar es contraindicado para el trasplante.  El UWMC es un lugar libre de humo."
					    note = note &"<br />"
					    note = note &"<br />Si tiene alguna pregunta acerca de su cita, por favor llamar a Melissa Foo al 206-598-3882."
					    note = note &"<br />"
					    note = note &"<br />Si usted tiene alguna pregunta o queja de nuestro programa de trasplante, usted siempre puede contactar al Equipo de Trasplante al 206-598-6994 o la línea de emergencia UNOS por medio del 888-894-6361."
					    note = note &"<br />"
					    note = note &"<br />Lo esperamos el día de su cita." 
					    note = note &"<br />"
						note = note &"<br />"
						note = note &"<br>Sinceramente,"
						note = note &"<br>"
						note = note &"<br />"
						note = note &"<br />El Equipo de Trasplante de Riñón" 
                        note = note &"<br />Servicio de Trasplante del UWMC"

					    objRS3.Close
					    Set objRS3 = Nothing
					    
					    If Request.Form("btnSubmit") = "SEND" Then 
		         	         
	                	    patno = "U" & Replace(objRS("HospitalNum"),"-","")
	                	   
	                	    note = "<br>"&objRS("LastName")&", "& objRS("FirstName")&" "&patno
	                	    note = note &"<br>Letter Authenticated"
	                	    note = note &"<br>Service Date: "&Date
	                	    note = note &"<br>MAX Note Authenticated by "&objUser("EmployFname")&" "&objUser("EmployLname")&" on "&Date
	                	    note = note &"<br>"
	                	    note = note &"<br>"
	                	    note = note &"<br><b>Appointment Letter</b>"
	                	    note = note &"<br>"
	                	    note = note &"<br>"
	                	    note = note &request.form("txtNote")
	                	    note = note &"<br>"
	                	    note = note &"<br><b>Signature Line</b>"
	                	    note = note &"<br>Electronically Reviewed/Signed On: "&Date&" "&Time
	                	    note = note &"<br><br>________________________________________________"
			            	note = note &"<br>By: "&objUser("EmployLname")&", "&objUser("EmployFname")
	                	    note = note &"</html>"
	                	    
	                	   
	                	    
		                    saveNote Mid(patno,1,8),note,"TRANO^flex","Transplant Services",Date,"","","","","",""		
		     			
					     ElseIf Request.Form("btnSubmit") = "Print Preview" Then 
	                             
	                    Else%>
				        <form action="letterKSpanish.asp?ID=<%=Request.QueryString("ID")%>&Referral=<%=Request.QueryString("Referral")%>" method=post name=frmDisplay ID="Form1">
		                <font color="red"><b>SEND THIS AUTHENTICATED NOTE TO ORCA/MIND</b></font>
		                <input type=submit name=btnSubmit value="SEND" >
		                  <br /><br />
		                 <input type=submit name=btnSubmit value="Print Preview" >
		                 <input type=hidden name="txtNote" value="<%=note%>" ></form>
                                <br><br>						
				
				            <% 
				            
				            End If	
	        
	    		            response.write note
					    
					    
					End If%>

				<%	End If

				'Close and dereference database objects

                     objUSER.Close
					Set objUSER = Nothing
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing

					oConn.Close
					Set oConn = Nothing
			%>
					</p>

	</body>

</html>
