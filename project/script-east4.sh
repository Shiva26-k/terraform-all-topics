#!/bin/bash
<html>
<head>
    <style>
        body {
            background-color: #004d40;
            color: #ffffff;
            font-family: 'Arial', sans-serif;
            text-align: center;
            padding: 50px;
            margin: 0;
        }
        h1 { color: #ffab00; font-size: 2.5em; margin-bottom: 20px; }
        p { font-size: 1.2em; margin: 10px 0; }
        .hostname { color: #ffccbc; }
        .ip-address { color: #80deea; }
        .version { color: #ff5722; font-weight: bold; font-size: 1.5em; margin-top: 30px; }
        strong { color: #e0f2f1; }
    </style>
</head>
<body>
    <h1> Google Cloud Platform -us-east</h1>
    <p><strong class='hostname'>Server Hostname:</strong> ${HOSTNAME}</p>
    <p><strong class='ip-address'>Server IP Address:</strong> $(hostname -I)</p>
    <p class='version'>Version-1</p>
</body>
</html>