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
					Dim item
					Dim objCmd4
					Dim oConn
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim PastHistory
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim objRSDelete
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function
					Dim HepList(11)
				                   
				    	                    HepList(0) = "Kiran Bambha"	
											HepList(1) = "Renuka Bhattacharya"
											HepList(2) = "Scott Biggins"													
											HepList(3) = "Robert Carithers"
											HepList(4) = "Rex Cheng"
											HepList(5) = "Marie Hawley"
											HepList(6) = "Charles Landis"
											HepList(7) = "Anne Larson"
											HepList(8) = "Iris Liou"
											HepList(9) = "Min Lyou"
											HepList(10) = "Sean Rossiter"
											HepList(11) = "Lei Yu"

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					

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
				
				 Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				 objRS1.Open "Select * from LiverTumorConf where PatientID = '"&objRS2("PatientID")&"' order by ConfDate desc ", oConn, 1, 3
				               
				Do While not objRS1.EOF
								
					'Start building the SQL string to update insurance table
					strSQL = "UPDATE LiverTumorConf SET "

					'Add the value to the SQL string
					strSQL = strSQL & "LastChange = '"& Cstr(Date) & "'"
					
					strSQL = strSQL & ", Requestor = '"& Cstr(newstr(Request.Form("txtRequestor"&objRS1("ConfID"))))&"'"
                    strSQL = strSQL & ", Question = '"& Cstr(newstr(Request.Form("txtQuestion"&objRS1("ConfID"))))&"'"
                    strSQL = strSQL & ", TreatmtPlan = '"& Cstr(newstr(Request.Form("txtTreatmtPlan"&objRS1("ConfID"))))&"'"

				   'Set the Where clause
					strSQL = strSQL & " Where (ConfID =" & objRS1("ConfID")&") "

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
					If Request.Form("txtRemoved"&objRS1("ConfID"))=1 then

						Set objRSDelete =  Server.CreateObject("ADODB.Recordset")
						objRSDelete.Open "Select * from LiverTumorConf where (ConfID = " &objRS1("ConfID")&")  " , Oconn, 1, 3

						objRSDelete.Delete

						'Close and dereference database objects
						objRSDelete.Close
						Set objRSDelete = Nothing	 
						
					End IF
					
					
					   
					
					objRS1.MoveNext
					Loop
				
		          objRS1.Close
			     Set objRS1 = Nothing  		
        
				If Len(Request.Form("txtNewConfDate"))>0 Then
					
					
					         Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				               objRS1.Open "Select TreatmtHistory from LiverTumorConf where PatientID = '"&objRS2("PatientID")&"' order by ConfDate desc ", oConn, 1, 3
				               
				               If not objRS1.EOF then 
				                       PastHistory =  objRS1("TreatmtHistory")
				               End If
				               objRS1.Close
			    	            Set objRS1 = Nothing

							strInsert = "INSERT INTO LiverTumorConf (PatientID,  ConfDate, HospitalNum, TreatmtHistory "
						        strValues = "Values (" &CStr(objRS2("PatientID")) &",'" & Cstr(Request.Form("txtNewConfDate"))&"', '" &Cstr(objRS2("HospitalNum"))&"','"&Cstr(PastHistory)&"'  "
                                                                
					            strInsert = strInsert & ", PatientName"
					            strValues = strValues &", '" & Cstr(newstr(objRS2("LastName")&", "&objRS2("FirstName")))&"' "
					            
					             strInsert = strInsert & ", Requestor"
					             strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewRequestor"))) & "'" 
					             
					             strInsert = strInsert & ", Question"
					             strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewQuestion"))) & "'"
					             
					             strInsert = strInsert & ", TreatmtPlan"
					             strValues = strValues &", '"& Cstr(newstr(Request.Form("txtNewTreatmtPlan"))) & "'"
					             
					             strInsert = strInsert & ", LastChange"
					             strValues = strValues &", '"& Cstr(Date) & "'"
					            
					                                            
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

										
				End If

			End If
			
			
                Set objRS =  Server.CreateObject("ADODB.Recordset")
				objRS.Open "Select* from LiverTumorConf where (PatientID =" & Request.QueryString("ID")&") order by ConfDate desc", oConn, 1, 3
					%>
					<h2>List of Liver Tumor Board Presentations</h2>
					<form   action="LiverTumorPresentations.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					<%If FullAccess then%>
							<input type=submit name=btnSubmit value="Save">
							<%end if %>
					<%If Request.Form("btnSubmit") = "Save" Then response.write "<font color=red>Saved Successfully!</font>"%>		
					<Table border=1 >
					<tr>
                            <td bgcolor="#dbdbdb" align="center">Remove</td>
                            <td bgcolor="#dbdbdb" align="center">Board Date <font color="Red">*</font></td>
                            <td bgcolor="#dbdbdb" align="center">Requestor</td>
                            <td bgcolor="#dbdbdb" align="center">Questions</td>
                            <td bgcolor="#dbdbdb" align="center">Plan/Impression</td>
						</tr>						

						<TR><td align="center"></td>
							<TD align="center"><input type=text name=txtNewConfDate onBlur="validate_date(this,'Conf Date')" maxlength=10  size=9></TD>
														
											
							<TD align="center">
                                     <select name="txtNewRequestor">
							        <option></option>
							             <%'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in HepList	%>
							        <option ><%=item%>
                                     <%Next%>
                                     </select>
                             </TD>		
							 <TD align="center"><textarea rows=10 cols=50 name=txtNewQuestion ></textarea></TD>		
							<TD align="center"><textarea rows=10 cols=50 name=txtNewTreatmtPlan ></textarea></TD>
								
							</TR>
			        	
						
							<%Do While not objRS.EOF%>
							
							  
							    <TR>
							        <td align="center"><input type=checkbox name="txtRemoved<%=objRS("ConfID")%>" value=1 ></td>
							        <TD align="center"><a href="liverTumorForm.asp?ID=<%=objRS("PatientID")%>&MRN=U<%=Replace(objRS("HospitalNum"),"-","")%>&VID=<%=objRS("ConfID")%>"><%=objRS("ConfDate")%></a></TD>
							        <TD align="center">
                                        <select name="txtRequestor<%=objRS("ConfID")%>">
							         <option></option>
							        <%
							        'Loop through the recordset adding each MD to the combo box
							        FOR EACH item in HepList	%>
							        <option value="<%=item%>" <% If objRS("Requestor")=item Then Response.Write "Selected"%>><%=item%></option>
                                     <%Next%>
                                    </TD>
							         <TD align="center"><textarea rows=10 cols=50 name=txtQuestion<%=objRS("ConfID")%> ><%=objRS("Question")%></textarea></TD>		
							        <TD align="center"><textarea rows=10 cols=50 name=txtTreatmtPlan<%=objRS("ConfID")%> ><%=objRS("TreatmtPlan")%></textarea></TD>
							       </TR>
							        
							
							<%objRS.MoveNext
							Loop%>
							</form >
					</table>
					<br>


				<%	'Close and dereference database objects


					objRS.Close
					Set objRS = Nothing
					

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		
		UserRS.Close
		Set UserRS=Nothing

		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

