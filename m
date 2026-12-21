Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3801C606A31A
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OrA+Ef5p
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 9275D454F2
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:22:35 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XXFLTKhY;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OrA+Ef5p;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 46F7D5034E
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:21:12 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLEhpvR3680617
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=; b=XXFLTKhYoY6UjME0
	2TG7AmEoJNsjexbMFlj+gCdnoo4CKTIfAuXxidAtX97QEsdDW+eeXJq1tZJdnC9g
	gfg58QK1oax20s9y4j20NTvLWS3MVtUwrBc6MPlRL8DUM98dA2VpDfwFFmQljgTQ
	0qL9ATBLnqEvcbUpVfJKcRYQpnRQcGphhCYNGpBrI3h9S4tc+nVhNONfono/WN+i
	+ktoYMuCDPfRaW/FgeHJANMqzdo8R2/ErJlOURIXey/QQw8OaAnrxNRUEb8lfvaI
	vGuvuKPbXml5RxPcTPdSky8kJuQc0VuzborjSabn3bAdMtE6yi23Tm4MhqVrr+H1
	JCAIgA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s03x9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:21:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f58b5fe292so2018445ad.1
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 07:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866470; x=1798471270; darn=lists.trustedfirmware.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=OrA+Ef5pRGsWXZCbQkQa17+SFM3L/T0oMAGQLMt8z3C1AJg57o8wNtCRFYFHMct+oW
         bUio5fD5Mf3h6zOzf9g6cX90dwh0GHhaRmeb//4pEMbo6tQ5gVq0gctkLWzwdfeEdQQe
         if5KpKxRHyhXPbjd7FC8qnYAZV60ikzGiK9gLQHnFE/okp0EUIS1bP/lLZQiKKkj6se+
         au8AZN3tfDSOgOEPM+YGFSwAZisFYcaJ611OW7KQPLHvhCp/iEvOUJRDyI19CKN2KuA+
         VMcLpe+9UzqlLqbJqYjlHulchmotZ/QC0jwPKITnlCUTnjtooZc1fTOe3UatIq2Pa+9x
         l1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866470; x=1798471270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4MI7dFeUamZ/zIZseC7FA1jmIYo8+6NdoaxHc0R047E=;
        b=kPkrh0fpkz10+e4K9Cj93UhPxTVJ56NvPzeoInwZvaUfLq5GzJOpETrnDqnTafbEcY
         yp/FwxOz/UpcHsuoj27TuRjCDPiWDH7U0no5U4Re5MHl9iRgLjTZ+7dQ11na+IPaU7Pr
         i722PLkY2siAdoNvVMgHOTNoBryX6L9Il6SebzaHir4GQPSmBO6s2c8J54LLJJOBNthI
         FDHn+XXsRdNJWLNQbxxC86MPj4qRMur684nwkdBDOuAVso5B3/Je2q2bzRQbL5S2F4/5
         CBtJtWrRfBVZ3FEavK3UNT11t+Hbdoc3XSPpBKeO1Kz1lGwiwaiifrhl1eijDsIZkEeN
         0fwg==
X-Forwarded-Encrypted: i=1; AL+hErGkjVPKvUf0ClIz1ybb1o1RPRDqiUv0SGSWJE7AKPyzYqhbb9lPCIa048vlNUcYDJSsLkgTDII=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uHmMzubK81cfc+INwgoXdh5VLCnbUgVvGxKE0PRblxk5aCmw3yM
	bWcRnpAnQuEdSEuZvBI6rutzszJTufTl1F/cjiv5ThZXDgk0uoi5UbwuZvaEiQemBO72dA+34O8
	658894mFOdijtJfjqlqQluJHSxIb+1UgqKQB0KdIMXrH9gZ5UTbmoIYNvOrLDjYRL3zLDRxov
X-Gm-Gg: AZFdTZdyOLxp/Lc+ESKm2Od0XV7brgY26Fo7tgR7Gz1fzM2ZnWZPscUIAp6xDX3GdP/
	hNvZC1NEAT1O+LsEKgY5mqBNjO7udPJQJMTlg1XCAWaO0lFEu3uidvdIzcX8G36xYMn/3F9zNrN
	6exmvw2u3ip70BcmUZBMiqVAqjuWLZmdYmbsTdhVudlxyz+TdOTO3NmQ/9nQXBg7nEg8Fux5CyW
	l1+URI1ReogDptahTqOsZg8GO2s5RtWzmw9D7JwsSTYLsMn26PiqD0jfaFgskCe83BYdC97DiIC
	edStQ2PsKcv9hBelZnIOcW4ZuanEAQsH04UkcGQMaDfkfEhF4qQtocXRHFkq1+qYNl8GqX8a9Ut
	TEfumyYqdLAjwKO83d7OsLcUGYBUhPCDcTi0B+U/ibx9vnJp5AGIqCwhC9i12h0vHUtndZavdqT
	L/t5vBDl49L8Qi82rz
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926885ad.10.1797866470519;
        Mon, 21 Dec 2026 07:21:10 -0800 (PST)
X-Received: by 2002:a17:903:8c4:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f7654c6befmr1926475ad.10.1797866469844;
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.21.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:21:09 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 20:50:37 +0530
Subject: [PATCH v6 3/3] MAINTAINERS: Add Qualcomm TPM driver entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-tpm_qcom_driver-v6-3-56e85a9ce48c@oss.qualcomm.com>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfXyDgI2ri5Swt5
 nKaml3YZ6HCNzQs8UswLAgh/ySNfM5sBaR4I//OlPZUCaDdeIfHksLtbfYYFRS0mvuNSUrs9XVy
 dLUPvS+8/89ao3jdwAcNt2t4K6Q7Ib6FGp5j779jIbWrD/IUmhViFLbbvlAdGwX3eJzolB1WZiD
 QHbVgBn9MAJUahW2qRl8rcdy1yN9wxVr+9PAxwunfOQRstdU01y1LzS4K9FGQjXKyQt1shX72dj
 xCYfvG0XeSbcUIPL4jg6Of/Sf+NChw4WFjMMupDJlKjvGDLMQ+aHc3J/2yZt3l5JH9XsLBXyAN/
 5GcV804HweH/5sHBFDAHIyNDgUGX5Mwrug+bA/XAE0otkSEULxN6KG8Hr3TR8H/gzpvd/95IG7f
 fPxrJC148JVq4mkgg657yglxk+DNwgGaQkTfL3sE4BJdBh6+Ya5K/G3d4rZVwxxoPPJaEidK3yz
 K144aqQ3e/bUNj6KWYQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfXxfS0ReUghWhy
 sGjKNRk2v6Wpvj/H+qD8u4+vMIuciKXOTShPlLsKYZi1B6VMm9rve8kM4xvWQLPGjkU35IqCPmx
 VPYDhQv1L2LaAft7oHh4cCosh8LAkmM=
X-Proofpoint-ORIG-GUID: EUZNBk6eIRwRqZzfK7QvYiIw8-T_sSux
X-Proofpoint-GUID: EUZNBk6eIRwRqZzfK7QvYiIw8-T_sSux
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b2943e7 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tHMf5gnvwFDjO4kcr9MA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210037
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-6.10 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.168.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.214.198:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[11];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCVD_TLS_LAST(0.00)[];
	NEURAL_HAM(-0.00)[-0.928];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 46F7D5034E
X-Spamd-Bar: ------
Message-ID-Hash: UPZ6HDMEPUQ6KKMW2IAUPUZJ5ZL7ITDM
X-Message-ID-Hash: UPZ6HDMEPUQ6KKMW2IAUPUZJ5ZL7ITDM
X-MailFrom: kuldeep.singh@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/UPZ6HDMEPUQ6KKMW2IAUPUZJ5ZL7ITDM/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a dedicated MAINTAINERS entry for the Qualcomm TPM driver, which
uses the Qualcomm TEE interface (qcomtee) to communicate with a TPM
Trusted Application running in TrustZone.

Reviewed-by: Jarkko Sakkinen <jarkko@kernel.org>
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 37bd0dbd65d5..91651256ddb0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23722,6 +23722,12 @@ S:	Maintained
 F:	Documentation/tee/qtee.rst
 F:	drivers/tee/qcomtee/
 
+QUALCOMM TPM DRIVER
+M:	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	drivers/char/tpm/tpm_qcom.c
+
 QUALCOMM TRUST ZONE MEMORY ALLOCATOR
 M:	Bartosz Golaszewski <brgl@kernel.org>
 L:	linux-arm-msm@vger.kernel.org

-- 
2.34.1

