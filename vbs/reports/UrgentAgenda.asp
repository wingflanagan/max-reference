<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
		
<SCRIPT LANGUAGE="JavaScript">



// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}



function validateSubmission(){
return confirm("Are you sure you want to send the note to ORCA/Mind?");
}

</SCRIPT>
		
		
	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">

			<tr>
				<td valign="top" width="597">

				<%'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objCmd
					Dim objCmd1
					Dim objCmd3
					Dim oConn
					Dim objRS3
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim MRN 
					Dim iReason
					Dim donorFlag
					Dim conn_tatyana
					Dim valCre
					Dim valBili
					Dim valINR
					Dim valMELDDate
					Dim valMELD
					Dim valListedMELD
					Dim valColor
					Dim objRSCre
					Dim objRSDelete
					Dim AgendaDate
					Dim objRSBili
					Dim objRSINR
					Dim mindRS
					Dim UMRN
					Dim mindRS1
					Dim maxOrigin
					Dim maxlabsdate
					Dim sql
					Dim maxcollectdate
					Dim maxcollectdate1
					Dim conn_mind,conn_mindh
					Dim Labresult
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


				Set oConn = Server.CreateObject("ADODB.connection")
				oConn.open Session("conn_max")
				
				

				'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing

				'Set required variables
				adCmdText = 1

If Request.Form("btnSubmit") = "Save" Then

								
				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select * from UrgentProcAgenda where ProcDate = '"&Request.Form("txtProcDate")&"' ", oConn, 1, 3

				Do While not objRS1.EOF
								
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE UrgentProcAgenda SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					strSQL = strSQL & ", PatientName = '"& Cstr(newstr(Request.Form("txtPatientName"&objRS1("ProcID"))))&"'"
					strSQL = strSQL & ", HospitalNum = '"& Cstr(Request.Form("txtHospitalNum"&objRS1("ProcID")))&"'"
					strSQL = strSQL & ", UrgentProc = '"& Cstr(newstr(Request.Form("txtUrgentProc"&objRS1("ProcID"))))&"'"
                    strSQL = strSQL & ", History = '"& Cstr(newstr(Request.Form("txtHistory"&objRS1("ProcID"))))&"'"
                    
					
				   'Set the Where clause
					strSQL = strSQL & " Where (ProcID =" & objRS1("ProcID")&") "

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
					
					
					'Delete patient when removed in checked
					If Request.Form("txtRemoved"&objRS1("ProcID"))=1 then

						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from UrgentProcAgenda where (ProcID = " &objRS1("ProcID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing	 
						
					End IF
					
					
					objRS1.MoveNext
					Loop

				objRS1.Close
				Set objRS1 = Nothing
				

	
			
		     If len(Request.Form("txtNewHospitalNum"))>0 then 
				    			   
                   If Len(Request.Form("txtNewHospitalNum"))=7 then
				   MRN = Request.Form("txtNewHospitalNum")
				   Else
				   MRN = Right(Request.Form("txtNewHospitalNum"),7)
				   End If
				   
		
			
				    Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				   objRS1.Open "Select * from max_adm.qLastImmunoReview where MRN='"&MRN&"' ", oConn, 1, 3
                    
                    If not objRS1.EOF then
                     
                             strInsert = "INSERT INTO UrgentProcAgenda (PatientID,  ProcDate,  HospitalNum "
						        strValues = "Values (" &CStr(objRS1("PatientID")) &",'" & Cstr(Request.Form("txtProcDate"))&"',  '" &Cstr(objRS1("HospitalNum"))&"' "
                                
                                
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS1("LastName")&", "&objRS1("FirstName")))&"' "
					            
					            strInsert = strInsert & ", UrgentProc"
					            strValues = strValues &", '' "
					            
					            strInsert = strInsert & ", History"
					            strValues = strValues &", '' "
					           
						        'Create the command object
						        Set objCmd3 = Server.CreateObject("ADODB.Command")

						        'Set the command object properties
						        Set objCmd3.ActiveConnection = oConn
						        objCmd3.CommandText = strInsert &") "& strValues &")"
						        objCmd3.CommandType = adCmdText

						        'Execute the command
						        objCmd3.Execute

						        'Close and dereference database objects
						        Set objCmd3 = Nothing
					Else
					
					Response.write "<font color=red>U number cannot be found in MAX</font>"	        
                    
                    End If
                    
                    
                     objRS1.Close
			    	Set objRS1 = Nothing
                    
              End If        
				
		End if
				
			
					    
				    AgendaDate = Request.Form("txtProcDate")
				    
				    
				    if len(Request.QueryString ("Conf"))>0 then 
				       
						AgendaDate = Request.QueryString ("Conf")
														    
				    end if 	%>

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td><font color="#191995" size=3><b>Agenda for Post Liver Transplant Urgent Procedures</b></font></td>
					</tr>
					</table>
					
							
                    <form action="UrgentAgenda.asp" method=post name=frmDisplay>
					<h2>Procedure Date:  
							
							<input type="hidden" name="Action" value="SelectDate">
							<input type=text name=txtProcDate onBlur="validate_date(this,'Procedure Date')"   size=10 value="<%=AgendaDate%>" > 
							<input type=submit name=btnSubmit value="Go">
										
                    <br />
                    <br />
                    <%if len(AgendaDate)>0  then %>
                   
					</h2>	
						<%Set objRS = Server.CreateObject("ADODB.Recordset")
						'Set the SQL string
						strSQL = "Select * from UrgentProcAgenda where ProcDate = '"&AgendaDate&"'  ORDER BY PatientName desc "
						'Open the recordset getting the patient details
						objRS.Open strSQL, Oconn, 1, 3%>


                        'Add event (Urgent Liver Proc) on Calendar
                        <%If not objRS.EOF then 
                            Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				            objRS1.Open "Select * from Schedule where dtDate = '"&AgendaDate&"'  and vcEvent='Urgent Liver Proc' ", oConn, 1, 3
                            If objRS1.EOF then 
                                'Add event on schedule
                                 oConn.Execute("INSERT INTO Schedule (dtDate,vcEvent)" & _
			    	              " VALUES ('"&AgendaDate&"','Urgent Liver Proc')")
        			    	
                            End If
                             objRS1.Close
			    	        Set objRS1 = Nothing
                        end if %>
                      
                        <br /><font color=green>**: Please enter Procedure info. and your name AFTER you add a new patient with U#</font>
						<Table border=1 >
						<tr>
						<td bgcolor="#dbdbdb" align="center">Remove</td>
						<td bgcolor="#dbdbdb"  align="center">U#######<font color="Red">*</font></td>
						<td bgcolor="#dbdbdb"  align="center">_____Patient_____ </td>
						<td bgcolor="#dbdbdb" align="center">Procedure <font color=green>**</font></td>
						<td bgcolor="#dbdbdb" align="center">Immuno Labs Date</td>
						<td bgcolor="#dbdbdb" align="center">History</td>
						</tr>
						<TR>
						<TD align="center">&nbsp; </TD>
						<TD align="center"><input type=text name=txtNewHospitalNum  size="7" maxsize="8" > </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						<TD align="center">&nbsp; </TD>
						</TR>
						<%Do While not objRS.EOF
						 Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				         objRS1.Open "Select * from ImmunoReview where PatientID = '"&objRS("PatientID")&"' and LabDate <= '"&AgendaDate&"' order by LabDate desc ", oConn, 1, 3
                  
						%>
						<input type="hidden" name=txtHospitalNum<%=objRS("ProcID")%> value="<%=objRS("HospitalNum")%>">
						<input type="hidden" name=txtPatientName<%=objRS("ProcID")%> value="<%=objRS("PatientName")%>">
						<TR>
						<td align="center"><input type=checkbox name="txtRemoved<%=objRS("ProcID")%>" value=1 ></td>
						<TD align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=demog&MRN=U<%=replace(objRS("HospitalNum"),"-","")%>&page=vbs/patient/summary.asp&ID=<%=objRS("PatientID")%>>U<%=replace(objRS("HospitalNum"),"-","")%></a></TD>
						<TD align="center"><%=objRS("PatientName")%></TD>
						<TD align="center"><textarea rows=5 cols=30 name=txtUrgentProc<%=objRS("ProcID")%> ><%=objRS("UrgentProc")%></textarea></TD>
                        <TD align="center"><%if not objRS1.EOF then response.write objRS1("LabDate")%>&nbsp; </TD>
						<TD align="center"><textarea rows=5 cols=30 name=txtHistory<%=objRS("ProcID")%> ><%=objRS("History")%></textarea></TD>
                        </TR>
							<%
							objRS1.Close
			    	        Set objRS1 = Nothing
							objRS.MoveNext
						
					    	Loop
						
						objRS.Close
					   Set objRS = Nothing%>
						</table>
						<br />
						<%If FullAccess then%>
                         <input type=submit name="btnSubmit" value="Save"><br />
                         <%end if%>
						</form>
						
					<br>
					<table border="0" cellpadding="0" cellspacing="0" width="100%">

					<tr>
					
					<td width="25%" ><form target="report" action="UrgentAgendaPreview.asp" method=post name=frmDisplay>
								<input type="hidden" name=txtProcDate value="<%=AgendaDate%>">
								<input type=submit name=btnSubmit value="Printable Report"></form></td>
					
					</tr>
					</table>

                <%End If
                    
					oConn.Close
					Set oConn = Nothing%>
					

					</td>
			</tr>
		</table>
	</body>

</html>

