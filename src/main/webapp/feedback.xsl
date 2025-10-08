<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<xsl:template match="/">
		<html>
			<head>
				<title>User Feedback</title>
				<style>
					body { font-family: Arial; background: #f4f4f4; }
					h2 { text-align: center; color: #333; }
					table { border-collapse: collapse; width: 80%; margin: 20px auto;
					background: white; box-shadow: 0px 0px 10px #ccc; }
					th, td { border: 1px solid #333; padding: 10px; text-align: center; }
					th { background: #4CAF50; color: white; }
					tr:nth-child(even) { background: #f9f9f9; }
				</style>
			</head>
			<body>
				<h2>User Feedback</h2>
				<table>
					<tr>
						<th>Username</th>
						<th>Email</th>
						<th>Message</th>
						<th>Rating</th>
					</tr>
					<xsl:for-each select="feedbacks/feedback">
						<tr>
							<td>
								<xsl:value-of select="username" />
							</td>
							<td>
								<xsl:value-of select="email" />
							</td>
							<td>
								<xsl:value-of select="message" />
							</td>
							<td>
								<xsl:value-of select="rating" />
							</td>
						</tr>
					</xsl:for-each>
				</table>
			</body>
		</html>
	</xsl:template>
</xsl:stylesheet>
