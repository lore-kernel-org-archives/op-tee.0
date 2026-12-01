Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF25606A327
	for <op-tee@archiver.kernel.org>; Tue,  1 Dec 2026 05:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iS7NPCd9
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 0D9054550B
	for <op-tee@archiver.kernel.org>; Tue,  1 Dec 2026 05:15:30 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iS7NPCd9;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id AE22F43A65
	for <op-tee@lists.trustedfirmware.org>; Tue,  1 Dec 2026 05:15:25 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12Kxfu2580279
	for <op-tee@lists.trustedfirmware.org>; Tue, 1 Dec 2026 05:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=; b=WyiFWWai4rfdGgdf
	Jx8K6kErIMltNOESbNNqTpAX3rMXBVwMTM9zvsqa5ON1nrCfdWdKLOfglpCILnjh
	OJ8LQzWhaxaD7jLuNVoFt6RHmSHcH5O13oX1MeWF8D1HD8b9zjq9I32W7W4im5KF
	+7vsdnyErlwnZsaq3n2kNGjqw/fd+HhcHo29iAVysc7uUhYpSB+MTefcBZ5iBhM4
	GFy3ukZ7OsbnUumswsCJLb59MR31yuJdNmFM9D9CfEpvj++VFFCu8cT/p8EA1KXq
	2ZEOuK3TQdPAFYq3Cabsgaj1juQCmWbqSlw1cOAMHH6lTs1k9SiB64HqFGZFXGkd
	o+qKJA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3jpmj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Tue, 01 Dec 2026 05:15:25 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so6869158a91.3
        for <op-tee@lists.trustedfirmware.org>; Mon, 30 Nov 2026 21:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102124; x=1796706924; darn=lists.trustedfirmware.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=iS7NPCd9j0rjNEry6i0oadHFIIFcxYKPcmsc+ytWToPVwizAYiykl1g4C0BR7YmP1b
         zDgL0Aoqfc2VQekd8qw/bBKrJ3DmkBQKq4wlgWUrPiZ/z/CsFvzlRjpDdB3yqI1EsP0w
         JNRraT+7YVH1KyBBq9Gm5AtGyBPOl0H0PcOiV9mK9y9f1nUJAVixZSaaxdwEK1Zl7aVB
         Xn0/bHyAjHNsBVXmEaoHYGjJpxCkJaxSYGemBrKeGBi6AF3S9XKxxU/ykblaI56UwwmJ
         w3aqMwdEm6tptFoXAZKxpxbXSHMLb6RiocjqNGWsDcvkTz8ZbxUD1nd0diyayYlSD3Nr
         x6/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102124; x=1796706924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=CL0cYf8p1N/92SbAIzPg9WaSWZsY5ZHhs7GayuOkoCAfulKgGNiFc5rDHkylhzLdLG
         VlTGcQJiYangtdQPT1slsRksIEmKHrMCSQXdMjqf/+NusaCbb4Nsm5Bbc+kSlg9Bk7Re
         PRF4bE9kWGHbaeLUQo/BaKBF06/fgfbSFC1+DsUV4xAr+BRdi5zJQ30B46Na9rUfMocn
         rOeqdhiANATEEjpAKSPnHkewDn/8KUaVfrP2mvGKHpE+b8QQ9BAad2BbssHn1p//r8Lg
         +pZ0tVTustqli1nnkaZpF0T4Ho1Fy0FD3VlsOhhko/Ej7ydBMmE2bw4RZcskXuZ4E5TO
         F2Qw==
X-Forwarded-Encrypted: i=1; AL+hErFculzGbekyd/5qdazYRs4sS29Rs7VDNNjr49St9Xf9iZO1X8qHhqz/hhrrJ2sRB/nq9LMrdDk=@lists.trustedfirmware.org
X-Gm-Message-State: APuU4Z9FY1JWhe5GYPgqSODqw9DJYyn1DTcBy3SF9xfdyvE3y30sRd9F
	NN8sLXHOIXb9UO3sh5gMBI8q9XNK4I4t0B/tpDd/3c6oosymanUeDWoSI+Rbsm+3ZVb+/UNHbIf
	QaiVfvU2f+ZF+ToxaQW9A8eVXBx6N7hgsvimJY4mtGcxnOCCAehty+fBmRYMMAZ8j/uZJsFID
X-Gm-Gg: AZFdTZdqClqAEqTrmDgonAI/6yZiiwYTYzYqi2TqJRHReZP88rfkKQ8F+JoCbyrA+xZ
	dEB2O9mmeE2Ob+oP79GgQbz9+SMftp05Z/urcCzt+sYo/+c2LVpiUYTTW3N2f9G8WJAanTBulKP
	UQdyltnF+tSDtxrKeGJfIosEP+HaGd8Uc8jeDRmCCgZiz4A9ef1y/GVVqaD7m3LVVqhlWwQW2sT
	AoEUjeRzybQ/hTIWNIFlDGQQiApcjNWbQ8z4fuy6IDP+x1lYgBoqTI+JDmsCuuGAN4ANzxxggnd
	H+HQ8XF7TbxTTuI2+bKEJ3hxY0M4CCQZHV59o/ZRaAaPi1ovzQ7zNNF/fFchCBnx116fpp9kH5z
	GxEKBc+Fcwvgztty21hzPAYQzta4Ipv/Sotn4sm109XMvlkoxAWSHMtdgRZnV+8wQkQ0zjgCobR
	IM8nk=
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36995000a91.45.1796102124142;
        Mon, 30 Nov 2026 21:15:24 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36994954a91.45.1796102123523;
        Mon, 30 Nov 2026 21:15:23 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm56597090a91.6.2026.11.30.21.15.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:15:22 -0800 (PST)
Message-ID: <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:45:18 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Jarkko Sakkinen <jarkko@kernel.org>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
 <aw2nAsAvYvMolv3X@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <aw2nAsAvYvMolv3X@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: GQ-Fynx_YduRt2Z3XGu-XLO2MOWUPHi3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX0W90zD3QEbNJ
 p4Ac/Rbki8hJOk6odL73cujHRt7bJdNqGKSpqEgtnxDiLikuCYDCPfc/Vyj2OZlO5W40U06hAV0
 O7TwldDsxmAFOB7B2mtI+NHD/wh3wZIn7gFbeDDXnjZYt5tD5hlCuQ3IU+L87wNPSADFhIOHgA2
 WXptWjurayRVTcCdsfjQUg860CymUPM5eZ6uZvWNSiHH/+IomoblKnkVPX23zeaLiBgJGwIEq1v
 JWcFa/ddyobxJ0CD7K02ONB8tUgehr+L1qlRdv7QqY3yZxnZi2aIfoQ7BM9cYQqZKxfynshk2+h
 5zldmT81nmCdyFi9hNvAeAss89OnFU7yJbNVaTJNXGMB51KwPgKPC7dA7tQDIuNyeu8dozx4q5t
 zX3jflcu0+jQ+8xHmiy6F1MB3KBIgmMSQl7bZgKjrC8yhZpkPO9Pzz2vOmLM0ImpWWvFXxl0E30
 LPOPY1fv6v74I0TazMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX/ZiSXK1BZ9ut
 xovazhscWW9gLr64Rr6hqPhg18uI60TL2CFxnyq3Ft3uOOxWJpQIO0INNNdBE0q15Ope9cwWh7P
 PwMFoqCIf18q5w7lbFAYJqgkpxPCLx4=
X-Proofpoint-GUID: GQ-Fynx_YduRt2Z3XGu-XLO2MOWUPHi3
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e57ed cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cmcjJ67XBXA7Fmqbw2IA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010020
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-3.07 / 15.00];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	MIME_GOOD(-0.10)[text/plain];
	BAYES_HAM(-0.07)[62.24%];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	RCPT_COUNT_SEVEN(0.00)[10];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_COUNT_THREE(0.00)[4];
	RCVD_IN_DNSWL_NONE(0.00)[209.85.216.69:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,vger.kernel.org,lists.trustedfirmware.org,ziepe.ca,gmx.de,oss.qualcomm.com];
	NEURAL_HAM(-0.00)[-1.000];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	DNSWL_BLOCKED(0.00)[205.220.180.131:from];
	RCVD_TLS_LAST(0.00)[];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: AE22F43A65
X-Spamd-Bar: ---
Message-ID-Hash: OD23WYLKRITNV4KVWRB6V3L2HWVROTYH
X-Message-ID-Hash: OD23WYLKRITNV4KVWRB6V3L2HWVROTYH
X-MailFrom: kuldeep.singh@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
CC: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>, Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>, Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/OD23WYLKRITNV4KVWRB6V3L2HWVROTYH/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>> Hi Jens,
>> FYI, The dependent series[1] and this series both are now in ready to
>> pick state.
>>
>> [1]
>> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> -- 
>> Regards
>> Kuldeep
>>
> 
> I thought that I ack these and they get pulled through tee tree? Not
> sure what is expected but this looks TEE patch dominated.

Hi Jarkko,
Yes, you R-b'ed series[1] and this is expected to be picked from TEE
tree due to the dependencies. Likewise you highlighted in older
thread[2] too.

Jens will be able to collect your R-b tags while picking the series as
b4 will auto populate it. If needed I can send next rev with tags added.

[1] https://lore.kernel.org/all/awBEwJf3CIjTvtid@kernel.org/
[2] https://lore.kernel.org/all/athuhfkfGPZp_YXT@kernel.org/

-- 
Regards
Kuldeep

