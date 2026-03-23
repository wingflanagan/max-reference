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
			


	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtNewVisitDate,"The Visit Date is empty")==false) {txtNewVisitDate.focus(); return false;};
		if (txtNewProgram.selectedIndex == 0) {alert('The Program is empty'); txtNewProgram.focus(); return false;};
		}
		}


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



	</SCRIPT>

					<%
					'Declare variables needed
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
					Dim UserRS1
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim oRS1
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim rs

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
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					UserRS.Close
					Set UserRS=Nothing
					
					Set UserRS1=Server.CreateObject("ADODB.recordset")
					Set UserRS1 = oConn.Execute("SELECT * FROM Employees WHERE EmployeeLogin = '" &Session("user_id")& "'")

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
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					
					<hr>
					
				<%
				
			

			If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtNewCommittee"))>0 Then
						
							'Start building the SQL string
							strInsert = "Insert into CommitteeConf (ReferralID"
							strValues = "Values ('" &CStr(Request.QueryString("Referral")) & "' "

							strInsert = strInsert & ", Committee"
							strValues = strValues &", '" & Cstr(Request.Form("txtNewCommittee"))&"' "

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
							
							
							Set objRS3 =  Server.CreateObject("ADODB.Recordset")
							objRS3.Open "Select CommitteeDate from WorkupDonor where ReferralID ="&Request.QueryString("Referral")&" ", Oconn, 1, 3
							if not 	objRS3.EOF then
								If IsNull(objRS3("CommitteeDate")) or Len(objRS3("CommitteeDate"))=0 then
										'Start building the SQL string to update insurance table
										strSQL = "UPDATE WorkupDonor SET "

										'Add the value to the SQL string
										strSQL = strSQL & " LastChange = '"& Cstr(Date) & "' "
										strSQL = strSQL & ", CommitteeDate = '"& Cstr(Request.Form("txtNewCommittee")) & "'"
										strSQL = strSQL & ", CommitteeID = '"& Cstr(UserRS1("EmployeeID")) & "'"
										'Set the Where clause
										strSQL = strSQL & " Where (ReferralID =" & Request.QueryString("Referral")&") "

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
							
							End If
							objRS3.Close
							Set objRS3 = Nothing
							
								
				End If
				
				Set oRS1 = Server.CreateObject("ADODB.Recordset")
			    oRS1.Open "Select ConfID from CommitteeConf where ReferralID = '"&Request.QueryString("Referral")&"' ", oConn, 1, 3
			    
			    Do While not oRS1.EOF
			    
				If Request.Form("btnSubmit"&oRS1("ConfID"))="Delete" then
				        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				        objRS1.Open "Select * from CommitteeConf where (ConfID = " & oRS1("ConfID")&") " , Oconn, 1, 3

				        objRS1.Delete

				        'Close and dereference database objects
				        objRS1.Close
				        Set objRS1 = Nothing
				End If
				
				oRS1.MoveNext
				Loop
				
				oRS1.Close
				Set oRS1 = Nothing
				

			End If
			
			


					Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute
					%>
					
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
						<tr>
							
							<td>Last updated: <%=objRS("WLastChange")%></td>
							<td><p>Organ: <font color="Red"><%=objRS("Organ")%></font></p></td>
							<td><p>Referred on: <font color="Red"><%=objRS("ReferralDate")%></font></p></td>
					</tr>
					</table>
					<hr color="#191995">
					
					<%if  objRS("Organ")="Liver" or objRS("Organ")="Intestine"  then%>
					
					
						
					
					
					            <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
					            objRS1.Open "Select * from max_adm.qPreTxClinical Where (ReferralID =" & Request.QueryString("Referral")&")", oConn, 1, 3

            					
					            Set objRS4 = Server.CreateObject("ADODB.Recordset")
					            objRS4.Open "Select * from  qPhysicians Where PatientID =" &Request.QueryString ("ID")&" and  Referring = '1' ", oConn, 1, 3%>
            					
					         
					            <table border="0" cellpadding="0" cellspacing="0"  bgcolor="#dbdbdb" ID="Table2">
							            <tr align="right">
								            <td width="30%" align="left" ><Font color="#191995"  size=2><b>Age: <%=objRS2("PatientAge")%> years</b></Font>
								            <br><br><Font color="#191995" size=2><b>Weight: <%=objRS1("kgWeight")%>kg.</b></Font>
								            <br><br><Font color="#191995" size=2><b>BMI: <%If len(objRS1("BMI"))>0 then response.Write Round(objRS1("BMI"),1)%></b></Font>
								            <br><br><Font color="#191995" size=2><b>Hep. Adv.: <%=objRS1("Name") %></b></Font></td>
								            <td width="30%" align="left"><Font color="#191995"  size=2>	<b>Gender: <%=objRS2("Gender")%></b></Font>
								            <br><br><Font color="#191995"  size=2><b>Race: <%=objRS2("Race")&" "&objRS2("Ethnicity")%><%if Len(objRS2("PrimLanguage"))>0 then response.write "<br>Language: "&objRS2("PrimLanguage")%> <% If objRS2("Interpreter")=True Then Response.Write  " Interpreter needed"%></b></Font>
								            <br><br><Font color="#191995" size=2><b>Height: <%=objRS1("cmHeight")%>cm.</b></Font>
								            <br><br><Font color="#191995" size=2><b>ABO: <%=objRS1("ABO")%></b></Font>
								            <br><br><Font color="#191995" size=2><b>Surgeon: <%If Len(objRS1("TalkToWhom"))>0 then response.write Right(objRS1("TalkToWhom"),Len(objRS1("TalkToWhom"))-InStr(objRS1("TalkToWhom")," "))%></b></Font>
								            </td>
								            <td width="40%">
								            <%
            					            Set rs = oConn.Execute("SELECT PicSeq FROM Pictures WHERE PatientID = "&Request.QueryString("ID")&" ORDER BY PicSeq desc")
            					            If rs.EOF Then
                					            Response.Write "<img src=../pictures/"&objRS2("HospitalNum")&".jpg border=0 width=300 height=200>"
                				            Else
                				   	            Response.Write "<img src="&Session("max2Url")&"picDownload.aspx?ID="&Request.QueryString("ID")&"&PicSeq="&rs("PicSeq")&" border=0 width=300 height=200>"
                				            End If
					  			            rs.Close
					  			            Set rs = Nothing
                				            %>
								            </td>
            							
							            </tr>
							            <tr><td colspan="2"><Font color="#191995" size=2><b>Travel time: <%=objRS2("TravelTime")%></b></Font></td>
							            <td></td></tr>
							            <tr><td colspan="3"><Font color="#191995" size=2><br /><b>Referred by: <%If not objRS4.EOF then Response.write objRS4("FName")&" "&objRS4("LName")&", "&objRS4("Address1")&", "&objRS4("City")%></b></Font></td></tr>
            							
					            </table>
            					

						            <%
					         
					            objRS4.Close
					            Set objRS4 = Nothing
					            
					             objRS1.Close
					            Set objRS1 = Nothing  %>

					            <hr color="#191995">
			<%If objRS("Organ")="Liver" then %>		            
					   <table border="0" cellpadding="0" cellspacing="0"  >
					   <%if  objRS("PatientType")="Donor" then%>
					    <tr><td width="50%"><form  action="LLcommitteeForm.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form4">
					<input type=submit name=btnSubmit value="Medical Workup Report"></form></td>
					   
					   </tr>
					
					   <%else %>
					   <tr><td width="50%"><form target="report"  action="committeeForm.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form2">
					<input type=submit name=btnSubmit value="Pre-tx Medical Report with PHI"></form></td>
					   
					 
					 <td width="50%"><form target="report"  action="committeeFormNoPHI.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form1">
					<input type=submit name=btnSubmit value="Pre-tx Medical Report without PHI"></form></td>
					 
					<td align="right"><form target="report"  action="../reports/letterCoverSheetWU.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay ID="Form3">
					<input type=submit name=btnSubmit value="Cover Letter to MD"></form></td></tr>
					  
					  <%end if %>
					  </table>
				<%end If %>	
					
					<%end If %>
					
					<p>List of Transplant Selection Committee Conferences</p>
					<form  action="preTxOutcome.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<Table border=1 >

							<th  bgcolor="#dbdbdb" align="center">Conference Date <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center">Decision <font color="Red">*</font></th>
							<th bgcolor="#dbdbdb" align="center"></th>
							<%if objRS("PatientType")="Donor" or objRS("Organ")="Liver" or objRS("Organ")="Intestine" then %>
							<%else %>
						    <th bgcolor="#dbdbdb" align="center">Conference Overhead</th>
						    <%end if %>

						<%
					If FullAccess then%>

						<TR>
							<TD align="center"><input type=text name=txtNewCommittee onBlur="validate_date(this,'Committee Date')" maxlength=10  size=9></TD>
							<TD align="center">&nbsp; </TD>
							<td align="center"><input type=submit name=btnSubmit value="Save"></td>
							<%if objRS("PatientType")="Donor" or objRS("Organ")="Liver" or objRS("Organ")="Intestine" then %>
							<%else %>
							<td>&nbsp; </td>
							<%end if %>
								
						</TR>
						<%End If
						If Len(objRS("ConfID"))>0 then%>
							<%Do While not objRS.EOF %>
							<%if objRS("PatientType")="Donor" or objRS("Organ")="Liver" or objRS("Organ")="Intestine" then %>
							<TR>
							<TD align="center"><a href="Committee.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString ("ID")%>&Conf=<%=objRS("ConfID")%>"><%=objRS("Committee")%></a></TD>
							<TD align="center"><%=objRS("Decision")%>&nbsp; </TD>
							<%if UserRS1("Job")="Nurse" then%>
							<td align="center"><input onclick="return confirm('Are you sure you want to delete this conference date?')" type=submit name="btnSubmit<%=objRS("ConfID")%>" value="Delete"></td>
							<%else %>
							<TD align="center">&nbsp;  </TD>
							<%end if %>
							</TR>
							<%else %>
							<TR>
							<TD align="center"><%=objRS("Committee")%></TD>
							<TD align="center"><%=objRS("Decision")%>&nbsp; </TD>
							<%if UserRS1("Job")="Nurse" then%>
							<td align="center"><input onclick="return confirm('Are you sure you want to delete this conference date?')" type=submit name="btnSubmit<%=objRS("ConfID")%>" value="Delete"></td>
							<%else %>
							<TD align="center">&nbsp;  </TD>
							<%end if %>
							<TD align="center"><a href="KPselectionConf.asp?Referral=<%=Request.QueryString ("Referral")%>&ID=<%=Request.QueryString ("ID")%>&Conf=<%=objRS("ConfID")%>">Open Selection Conference Screen</a>&nbsp;  
							   </TD>
							  </TR>
							 <%end If %> 
							<%objRS.MoveNext
							Loop
						End IF	%>
						
                      					
					</table>
				      </form>	
		<%
		'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing    
					
					
					
		Set objCmd3 = Server.CreateObject("ADODB.command")
					Set objParm = Server.CreateObject("ADODB.Parameter")
					Set objRS = Server.CreateObject("ADODB.recordset")

					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = "qPreTxCommittee"
					objCmd3.CommandType = adCmdStoredProc

					objParm.Name = "IDReferral"
					objParm.Type = adInteger
					objParm.Direction = adParamInput
					objParm.Value = Request.QueryString("Referral")

					objCmd3.Parameters.Append objParm

					Set objRS = objCmd3.Execute 
	if objRS("PatientType")="Donor" then
	
	Else	%>		
					
		<%if objRS("Organ")="Liver" then%>
            
            <p>Scheduled Selection Committee Conferences</p>    
                <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Liver' and PatientID = '"&Request.QueryString ("ID")&"'  ORDER BY CommitteeDate desc "
						objRS1.Open strSQL, Oconn, 1, 3%>
				<Table border=1 >
				<% If FullAccess then %>
				<form action="../reports/ProposedLAgenda.asp" method=post name=frmDisplay>
				<tr>
				       <td><input type=text name=txtAgendaDate onBlur="validate_date(this,'Committee Date')"   size=10  > </td>
				       <td align="center"><input type=checkbox name=txtNewHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >Formal
							<input type=checkbox name=txtNewDiscHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >Discussion
							<input type=submit name=btnSubmit value="Add">
							</td></form>
				       <td align="center">
				       <form action="../LSCAgenda.asp" method=post name=frmDisplay>
				       <input type=hidden name=txtNewHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >
				       <input type=submit name=btnSubmit value="Open Calendar"></td>
				       </form>
				      
				</tr>	
				<%end if %>
				<%Do While not objRS1.EOF
				
				    Set oRS1 = Server.CreateObject("ADODB.Recordset")
					oRS1.Open "Select PConfID from LTxWorksheet Where (PConfID ='"&objRS1("PConfID")&"')", oConn, 1, 3
%>	
				<TR>
						<td align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=SCA&page=vbs/reports/ProposedLAgenda.asp?Conf=<%=objRS1("CommitteeDate")%>><%=objRS1("CommitteeDate")%></a></td>
						<td align="center"><%=objRS1("PresentationType") %></td>
						<%if not oRS1.EOF then %>
						<TD align="center"><a href="LTxWorksheet.asp?ID=<%=Request.QueryString ("ID")%>&Conf=<%=objRS1("PConfID")%>">Open Worksheet</a>&nbsp;  </TD>
                        <%else %>
                        <TD align="center">&nbsp; </TD>
                        <%end if %>
                        
				</tr>
				<%oRS1.Close
				Set oRS1 = Nothing
				
				
				objRS1.MoveNext
						
						Loop
						
						objRS1.Close
					   Set objRS1 = Nothing%>
						</table>		
						

        <%Elseif objRS("Organ")="Kidney" or  objRS("Organ")="Pancreas"  or objRS("Organ")="Kidney&Pancreas" then%>
            <br /><br />
            <p>Scheduled Selection Committee Conferences</p>    
                <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						strSQL = "Select * from ProposedCommitteeConf where Organ = 'Kidney/Pancreas' and PatientID = '"&Request.QueryString ("ID")&"'  ORDER BY CommitteeDate desc "
						objRS1.Open strSQL, Oconn, 1, 3%>
				<Table border=1 >
				<% If FullAccess then %>
				<form action="../reports/ProposedKPAgenda.asp" method=post name=frmDisplay>
				<tr>
				       <td><input type=text name=txtAgendaDate onBlur="validate_date(this,'Committee Date')"   size=10  > </td>
				       <td align="center">
				            <input type=checkbox name=txtTeamHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >Team
							<input type=checkbox name=txtSurgHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >Surgical Review
							<input type=checkbox name=txtNewHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >New
							<input type=checkbox name=txtReferralHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >Referral Review
							<br ><input type=checkbox name=txtRevisitHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >Revisit
							<input type=checkbox name=txtStatusReviewHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >Status Review
							<input type=checkbox name=txtLRDHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >LRDs
							<input type=submit name=btnSubmit value="Add">
							</td></form>
				       <td align="center">
				       <form action="../KSCAgenda.asp" method=post name=frmDisplay>
				       <input type=hidden name=txtNewHospitalNum value="<%=Replace(objRS2("HospitalNum"),"-","")  %>" >
				       <input type=submit name=btnSubmit value="Open Calendar"></td>
				       </form>
				</tr>	
				<%end if %>
				<%Do While not objRS1.EOF%>	
				<TR>
						<td align="center"><a target=_top href=<%=Session("max2Url")%>default.aspx?tab=SCA&page=vbs/reports/ProposedKPAgenda.asp?Conf=<%=objRS1("CommitteeDate")%>><%=objRS1("CommitteeDate")%></a></td>
						<td align="center"><%=objRS1("PresentationType") %></td>
						<td></td>
				</tr>
				<%objRS1.MoveNext
						
						Loop
						
						objRS1.Close
					   Set objRS1 = Nothing%>
						</table>		


							
         <%end if	

    
  End If                  
       	'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					Set objParm = Nothing
					Set objCmd3 = Nothing           

        UserRS1.Close
       set  UserRS1 = Nothing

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

