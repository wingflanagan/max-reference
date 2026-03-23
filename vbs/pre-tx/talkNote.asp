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


<% 
Dim objFSO, objFile, strAllFile, strFilePath 
Set objFSO = Server.CreateObject("Scripting.FileSystemObject") 
strFilePath = Server.MapPath("/document/max/reporting/"&Request.QueryString("note")&".htm")
Set objFile = objFSO.OpenTextFile(strFilePath) 
 Do
response.write objFile.ReadLine&"<br>"
Loop Until objFile.AtEndofStream
objFile.Close 
Set objFile = Nothing 
Set objFSO = Nothing 
%>

	</body>

</html>
