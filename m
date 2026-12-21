Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A0A606A333
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:41:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RErGiAaa
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 4D83C45517
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 15:41:25 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RErGiAaa;
	dkim-atps=neutral
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 58ED444A3C
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:41:20 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQdlS3455467
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:41:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CDFzWz8jimS0KQ+zKLdZyJvS
	UbzYMA/shmWBbSDkj5g=; b=HCVaCXvSKv6HiWrtzGc0BoSjoxRqK72XsbtiUw53
	3W63TUFpEf7DqUYuxncmSGidQBbLwD8OTE7844M+Pw9eiL7rWpaVXEXjxZta58Xn
	hWCHGrCVL0Y3dXpZf/sVgdY3QrwcKBT5+Dk+EPJA51dD8O9ZQ1D4MRBrk61cBMgK
	yTGyYp2fbPnNW11RTX+51aO+JWBaER60XtfVCDJCsw6pRQkcV5XMLXExzvzRgm+D
	XX4GyrW9/wqixKjxtIboAdROZVFUsqrNjtjFL/c5NR2DvIIPzwwC5LGsgVWM7jdA
	6Akr7Bc1nH47wliwG9RIFDaf4m99OFS8aJGByqRMVs1GKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsrng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 15:41:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94c91069873so918269285a.2
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797867678; x=1798472478; darn=lists.trustedfirmware.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=RErGiAaaQtWY+NOs9rL0lFIJJg3Pj4EL8aJSs8vZTEHcP3RCdcBmv2snXx3VjcHMty
         6Zft2s56KTIkHw+UZhrYX+mrQh8Y4Nwnkzgp+xYCrd8Z68kXX/i4fxQaIjKn7Unl9AhU
         m3uWhUriMAbOIBYZ+UHiZD5ei1P4EgvgAvcHxlinvxStbdZUht2YbT9XyUCEhYb2fxO7
         4ZH8RGcsCYAtDseO/QHqbh9ZtHGiciYJqXBoXARVA8C+ALzR6VP3vBpjN0EZN9ysmPPi
         fq8VeQ7g2jzLJWXykuvUjkxSu8uyqpztR1693Tj3zsXDwDaVin5JxoNTsHoPliG3sF7V
         Yn3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867678; x=1798472478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=BeXno6P7rxi2FTCXV2QLZSMDTCsfco+YY+XSi4m/XkLac1PGilI4Wly4Aj9cQ3Y1Z9
         qhr0Jt8P6WNXtbE3CB6QJtlDhkkoby70RFCwG8CC265K/coSUfNRkdumVK3H3LhzBofS
         ME92MivZIovgbqaSfWmf936DlSNGZ4U8pwCJKAmjfKVka6NZ9NED54I6nkogpVTqCvkG
         nzu/PpfE3bHd8Ues8jv77qy6+DOjfSOkNoNp5mdUlwjZ3yPUPcYkoFYMp3whi4YFrVvV
         3fwOY8zxwIC23fVPPFIPMGG/9Y56gKXOQZp6iTB+8xXvOokaYYyIEJKpSPHrifpdp0Mh
         YKcw==
X-Forwarded-Encrypted: i=1; AL+hErFkfwFZQjrg2ALGQyO202CzibhUSbiMn0ngzcFMGdNeEqJ4imd0fRWu05+h8XbsPYbiNDR6Iso=@lists.trustedfirmware.org
X-Gm-Message-State: AB4q+uFdaTtlDtRTEp6inNB3ntwaSknVJJ6ZQGSMyK3imdG/TJomsav3
	w6P3Rx70KJi73qJDPDVyt9LrQQTUsXIpcpEnIhIEQJD+C8EFICX4uHRPyTAP12xkRfgO07JFK5G
	KSpmG+Rw6bl2N7d55hUjojY3m69NrDmLt4xkGFgGJgn992N9LqWQuyp7dHaX13+zYDlDk8BCt
X-Gm-Gg: AZFdTZdrIQQoBc/2UVVGrC5JhfOIsDfKOOg9tW2vmvnQOLkeHMXMdly4g83vRVeCCYa
	mgon+hlIqE02yNq9YkTaGkUPYnlq0zI3vkX5PbGqLBpTemwN3VpWdWBvwuAv/A571iZlR7ha+mP
	I0rDiOvDsqCpbvqXdbxBnl3rLlZT/zg+K4iuFA8KwfLjOOzxAljgY7nA9j4aeheehw62pF/w29+
	NnS9KIpPZPud7QrBz//xrBd+hKiO8c1uQ5kIjM9nLR4WZH3WRRslXC1yFqW6uDXa7IXmHmn4aXf
	iU4lbZyEMVUoCmJbu0tx6GyuZRTao9Ol/2UG29zddhiwShfpr+RIm/FnhOP6l5fp9H2+DBUPp7y
	mTPPpccaXk0U5OBz1bbHUnMcqQ6fPU9v5ytPt43yb57HLQDc/3o8GMx4vFsWxIw9MJvmpbsOElo
	HPGZES4ZpnuxB3PIMyVBXjBiqZNu5yO7vCNQ1lNPtcx4x/XgT/y2Rk/c/z7NZKQ5M5lqQj6X3h
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452420585a.36.1797867677911;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452413585a.36.1797867677335;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1489520e87.72.2026.12.21.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:41:16 -0800 (PST)
Date: Mon, 21 Dec 2026 17:41:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Proofpoint-GUID: QZydcqEqjZ4TzfZX4W8149CqkeUKcLun
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfXzIvuMGWMFhNp
 ennhw9L/uijvGOBKRb+EgitHan9zMO97K6/bzp2meu081YG6sQBf4S2ziHDYJDzmFG8fkLDm3Jy
 WvrnYGI0KVcMd0LHdB7fuVlvn0RGC3A=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b29489f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: QZydcqEqjZ4TzfZX4W8149CqkeUKcLun
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX/9/hvxhyUO7K
 c8/2VBIYf+HkQ7zRx6HU1EQgpVTDf5wiFtCq8CllecOq/MH4rcs3wq4yuqgXnOSiO8AftqIzzHZ
 c/h1+6rWXs/HuS/V7absa0/o74+O+pvSKjhXQ9xadqGtyPRPnq94XdcrfJ+SpM/9IXfAE17GTGF
 pgHP7od6T0u+mUKa4tycyEJCSqgI5rc6CmnP6w7Ayf9t8YV66rkpXYZZQaFexC9ZXO/cFk8r+7V
 vR7oK66ZRb2pvXAV5F7REEojAij0lhsX+uW6A+5sykENBZnGGPOAOCpte95VPHHtpVuZm7jyEj1
 ZJqFdFcpo7WyDr/mD6k+POSiLd0poHrwhn1GoL+LnHAuo/HxXjdfo8PYcz40D8XVVI4lItN+Raj
 Zg7leoUUYNOd12TOjal7vtNNbB7lviO/BYN7sQAMmYRqSryqGVmYck+NW1MTEQaS8VFyq3WWmm3
 JJVxu6/E6fv5glKd4rg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210038
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-5.50 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.168.131];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_TWELVE(0.00)[12];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:26211, ipnet:205.220.168.0/24, country:US];
	NEURAL_HAM(-0.00)[-0.999];
	RCVD_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[oss.qualcomm.com,kernel.org,gmx.de,ziepe.ca,vger.kernel.org,lists.trustedfirmware.org];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.222.199:received];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	DNSWL_BLOCKED(0.00)[205.220.168.131:from];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 58ED444A3C
X-Spamd-Bar: -----
Message-ID-Hash: RWBGZHEGUYF4DN43OC3EW4RACF5TCUQD
X-Message-ID-Hash: RWBGZHEGUYF4DN43OC3EW4RACF5TCUQD
X-MailFrom: dmitry.baryshkov@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/RWBGZHEGUYF4DN43OC3EW4RACF5TCUQD/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> a non-secure SPI channel from the kernel. Arm's Base Boot Security
> Requirements (BBSR) v1.4 require that access to go through TrustZone
> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> Execution Environment (QTEE), which talks to the dTPM (or implements an
> fTPM) on the kernel's behalf.
> 
> This series adds a kernel driver for that TA, built on the QCOMTEE
> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> QTEE services.
> 
> This patch series functionally depends on below(first 5 changes specially)
> for qtee service discovery.
> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> Tested on Glymur-crd target with tpm2-tools utility.

Please mention, does it work with the standard WP firmware? Would it
work on the COTS Glymur laptops?

> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

-- 
With best wishes
Dmitry
