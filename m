Received: from lists.trustedfirmware.org (lists.trustedfirmware.org [18.214.241.189])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13622606A31A
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 09:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TK3IyMrj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B9mBQO9e
Received: from lists.trustedfirmware.org (localhost [127.0.0.1])
	by lists.trustedfirmware.org (Postfix) with ESMTP id 655A045BEB
	for <op-tee@archiver.kernel.org>; Mon, 21 Dec 2026 09:26:23 +0000 (UTC)
Authentication-Results: lists.trustedfirmware.org;
	dkim=pass (2048-bit key; unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TK3IyMrj;
	dkim=pass (2048-bit key; unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B9mBQO9e;
	dkim-atps=neutral
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	by lists.trustedfirmware.org (Postfix) with ESMTPS id 905F744F82
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 09:26:17 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pFqw4097301
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 09:26:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-type:date:from:message-id:mime-version:subject:to; s=
	qcppdkim1; bh=xDW6TXBuzWNMbCgVtjP2y+Zgm58YgGK+CfP4lOLn/wQ=; b=TK
	3IyMrjapvYIG7cw8pT0nPFh8E5ZpWuIXFBURdt5GRiQWigTxJKGdJ/9jAS51Cja+
	5GeTIyE1xz6o9y/XOEJ8MbnSRwC0EZhIhIS8Mq8wwkFl6X51MR4BuEL1CgCJEzE1
	AEaQVn7k6JmgqEiq6fUTJYk1YBQTN1+4zH/MqlMZrQO/cIGRCmeNI2vQlYb8FqTV
	QlBshx6DNQdrb7ia8/FqkFtzBHJoveSP2Cr9A1No1Vje9fZJnm3TvBRIlsqVmjw6
	xTvdcwNqSshSoaoEKcxzAeL9PX0KgwsKe8/H1XbES5103y8PFg1aLgCZyC94dqQ7
	H4xpRGoRErpssQvnrAcg==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpyuj0e38-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 09:26:16 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b903310cddso8118907b3.1
        for <op-tee@lists.trustedfirmware.org>; Mon, 21 Dec 2026 01:26:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845176; cv=none;
        d=google.com; s=arc-20260327;
        b=pDsVyIIJCCO4yKSXNcmVMZn2UYnBkSbVcJiDkzcLVILnz469Ki6uYrv9C/MIFxytCZ
         j1PI9L5xtHRn6IyS77EN99l0Kqb03EDlbDzLdJ/ME+AS0aBGIx2UaQM5e7olonJ1p/Fd
         uZFJnHokOzsrDnzbm5JafxCi6VwFBGq9NBxvthjw65xirPwrxE29UyfPx1jTVOnjy1mm
         tiO4Cm4+Pt2T23DyaDV+ZQMhHEc5oxQK/jmvrzRGpcpPK3trIeu/dyNnVicWXvwR0tdM
         PY30dE1rg4MbxNGJya/+CORsrbnQLEi0ZLBShmvDLaE54IuRg4ny22vKPZg2G09TXPGQ
         TeSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=xDW6TXBuzWNMbCgVtjP2y+Zgm58YgGK+CfP4lOLn/wQ=;
        fh=DBvxCipNH2RlJe8Lt8jDz73G7et6cRT4xOp4aNQo0jg=;
        b=nf3ykR2B8MrlK22PoHl70GHNv1Dg+O7DC9xNG6ezaPC2HMtUK0vFONn1/ZJ9BPRHAS
         TeS8oH5QLHBqOFoy4tcPdaSua3141v7tNrDFxdnEW80MfAP1lAl5FvCiAUfwM4mYBCp2
         D3Ja2zQu++ImGOgRhK7Un9mGYF60he44QDKwEEr78dfSOqCtprR2wXAR6vPa9Gk2KXY5
         9R7sbmrMLFIGVWsbjhDK/gPOUIUb3ANKusc8xjHQSq4PR73QG5aQrL4EIDlLi9lLoHRm
         UMaQWghjd6VLyBLmOM0K5gljModhHakM9xH3o28RIvZeiyZdPqdDmyuQjfbwq+UBtr4z
         fc/w==;
        darn=lists.trustedfirmware.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845176; x=1798449976; darn=lists.trustedfirmware.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xDW6TXBuzWNMbCgVtjP2y+Zgm58YgGK+CfP4lOLn/wQ=;
        b=B9mBQO9e2ToiRnZ0UaoslTsa8vN6zZqFomgVwtFgi4qmjURudr30voXck1+x8YofcU
         t8tPbZ9nHmfFNlH9vFdmcd4lRZ6KM7T2GH7lsmbQlNNJaielAbtuExEVsTHoJXHCxV82
         GUZ2FLlML4ut3TJaYQ4lIysB/OJ+L6W/eUIqWnXq4yFmyMJ0SfndFMto7DcIht/JwLus
         glsZ31fjehvIz8/s4y2Ic7I2WdTjsYumyEUSVkHeqpJKdH2LkrnG517BTHxP7v+O+4ls
         3a++PrQhWJOgd/XeJvG774YLYucntcgbHcEhoqMMVOSfuGuYwbeCoYCjnFasX8RC70+o
         1NQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845176; x=1798449976;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDW6TXBuzWNMbCgVtjP2y+Zgm58YgGK+CfP4lOLn/wQ=;
        b=eilW1W4oSC+Ko/B/12ozbv0rc3Io3VINW92bK7HM2gmkHlZxy01HaNVMxr97JnNCBH
         tq/UHYV3ZcCF8hf0bt/bk+GnrMPlOpxDNYwUt1+cOWbZBqAQ5Bo4ec8LOverhUKRec3Y
         mnswTl7IQ/hvg3Wf+KNzVqEx0Wi6EGzBWI8rfR5kxzSAc63speX4LGXpu3uqsy6Y6fuv
         +yM72sK8Xjjcbz+8XQGuryqDwfX6tsxlPtKu8UyOy3Gv4v7jRn5kzDgDstwP0Jqj9g4q
         DaXrl95qgDDeqZxCyWXwKMuD6YxG6+2K+CKXWjYd11PzHE6EKB42M1nl4pa6HueD74BH
         Wv4w==
X-Gm-Message-State: AB4q+uH1yyF5FnXm6Npu5qCICTNuK1x9U7K2XvTlLXnUbPd60MMSP+mr
	YtwpFtyRK1ABHlcS/i9zTMlWdSaZ4XEibXGmzAKTRtlaXGVLwIemfEKmL+BbhTl8mEYGjlCXd2n
	GrX8/N93/9w4WJS5h1Xx8/26XB5I0LMUXANgKEpsxNFx8nKGmmCPmQ5VUHaoukaNXowZmRJWsFA
	pG/D3dEFU4WqudpCE7leFcG6qRfICRWcdZUxGlUC4N2N6OHtXoBBD7oRNqXzdf
X-Gm-Gg: AZFdTZeVXZNOmjpySo1LGLEEGqdXvD6HmQ5QuDp5J0itPkwVRN1pc2ZFsP5heKl4oRp
	uTzijYonQkussiD29EnNCOIAs7wpA019NDTUJ77i5sUAP7hQJzJZGLpBcxsO9mclgYkL0pksZ2F
	R4BBeqemUJUmILggn3cO2Z0n9DaKuZrHPwpQxtuiCTLawHhHxMvwoEpaWcNreKpba1gKgPY0P1Z
	3V6u8Oebvwe7DKhgspF9kXEf2AeOmuRoX7DCGO5jn94CZJERXw=
X-Received: by 2002:a05:690c:287:b0:8b7:d7e3:b1ff with SMTP id 00721157ae682-8b8e341f844mr19134717b3.68.1797845176132;
        Mon, 21 Dec 2026 01:26:16 -0800 (PST)
X-Received: by 2002:a05:690c:287:b0:8b7:d7e3:b1ff with SMTP id
 00721157ae682-8b8e341f844mr19134667b3.68.1797845175637; Mon, 21 Dec 2026
 01:26:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Jens Wiklander <jens.wiklander@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:26:04 +0100
X-Gm-Features: Aa3M54rMVWbG9qOKmDul_-zp-g19-ufPCIFgt4yo2iPuS-qCQTQexJxHkWlEx34
Message-ID: <CAGgiveV0WGi3HYquDexdU2XTvnHNJ-c6sJYyeQh77bno=Oa=jg@mail.gmail.com>
Subject: OP-TEE Contributions Forum, monthly meeting December 22
To: op-tee@lists.trustedfirmware.org
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=A4/5rKWG c=1 sm=1 tr=0 ts=6b28f0b8 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=b45o4kL6AAAA:8 a=7XHqbyKyR0Z1YwtyTfUA:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22 a=dhdsR-PFWuPJUldTnwXm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX583JarWbeBXn
 GtzIsrQyJY9U33Uwih5dyZxlEvU9TwuGaPOVpostnV2MIGUMcJS72wUxt7NewbfuOvT9rgEMeio
 I6jnBZ1A7gq2wQ1EWnfDx0TnS+tDWJQ5PddrszlXwLpSg5Ty4J7T6xgQ1/0vDufYREtdKEjAy0E
 LCTFlXWirUrDWFNbzXfF5MxQYRA+G3vSRSFsWJRpdzRquUbS7vDJmqfCYDPxcYZD+KHS/LqK4CH
 gj+6llUhmr2Z/nS10L2LUfepEWzuMAt3l4AfHyGv7rPoETHbhz5MKfOMbUp5wamK/x+bt1w0D9f
 3jpwwvSmoGfQznyvzaXF9hU//Ybo63ki4VjsRNkA0g7YgnMA/ynu737TDBbvTi4jjRJ5bKOV7pU
 xGeMlZwWX5hgIX3T0W2KWxjWDCn8VE+ixJdJMDVGWEaDBIetrdYEhsqffmbd9CYcqrgexPD1ods
 ZpnLJ7UWMTuibfedrLQ==
X-Proofpoint-ORIG-GUID: dWRpE2AtUbaAOD3SkH-8tAXDDbkpe9Wy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX9rWmCQPEkwQS
 8juPnPLZbcHhKePd06O5KHV5FuUn2CcCleWfjD47+VE70pit7p0UKiuUrCdaezJlsodmPuUVIWg
 iMBH4Xb4pUCDvrwpuORPOov1rdNgZXs=
X-Proofpoint-GUID: dWRpE2AtUbaAOD3SkH-8tAXDDbkpe9Wy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 adultscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026
X-Rspamd-Action: no action
X-Spamd-Result: default: False [-7.06 / 15.00];
	BAYES_HAM(-2.96)[99.85%];
	DWL_DNSWL_MED(-2.00)[qualcomm.com:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	DMARC_POLICY_ALLOW(-0.50)[oss.qualcomm.com,none];
	R_SPF_ALLOW(-0.20)[+ip4:205.220.180.131];
	R_DKIM_ALLOW(-0.20)[qualcomm.com:s=qcppdkim1,oss.qualcomm.com:s=google];
	RCVD_IN_DNSWL_LOW(-0.10)[205.220.180.131:from];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:22843, ipnet:205.220.180.0/24, country:US];
	MIME_TRACE(0.00)[0:+];
	NEURAL_HAM(-0.00)[-1.000];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_TLS_LAST(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DNSWL_BLOCKED(0.00)[209.85.128.200:received];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[op-tee@lists.trustedfirmware.org];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[qualcomm.com:+,oss.qualcomm.com:+]
X-Rspamd-Server: lists.trustedfirmware.org
X-Rspamd-Queue-Id: 905F744F82
X-Spamd-Bar: -------
Message-ID-Hash: QJMFM7UBMLDD6KLXXBWILT2XQWBCX2PN
X-Message-ID-Hash: QJMFM7UBMLDD6KLXXBWILT2XQWBCX2PN
X-MailFrom: jens.wiklander@oss.qualcomm.com
X-Mailman-Rule-Misses: dmarc-mitigation; no-senders; approved; emergency; loop; banned-address; member-moderation; header-match-op-tee.lists.trustedfirmware.org-0; nonmember-moderation; administrivia; implicit-dest; max-recipients; max-size; news-moderation; no-subject; digests; suspicious-header
X-Mailman-Version: 3.3.5
Precedence: list
List-Id: <op-tee.lists.trustedfirmware.org>
Archived-At: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/message/QJMFM7UBMLDD6KLXXBWILT2XQWBCX2PN/>
List-Archive: <https://lists.trustedfirmware.org/archives/list/op-tee@lists.trustedfirmware.org/>
List-Help: <mailto:op-tee-request@lists.trustedfirmware.org?subject=help>
List-Owner: <mailto:op-tee-owner@lists.trustedfirmware.org>
List-Post: <mailto:op-tee@lists.trustedfirmware.org>
List-Subscribe: <mailto:op-tee-join@lists.trustedfirmware.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Tomorrow, Tuesday, it's time for another OP-TEE contributors' monthly
meeting. For time and connection details, see the calendar at
https://www.trustedfirmware.org/meetings/

Topics:
- OP-TEE 4.12.0 release January 15 - handled by Jens if no one else volunteers
- Recent CI updates
- LTS branches - Qualcomm proposal
  + Year 1 - Full support - backporting fixes
  + Year 2 - Reduced support - TBD
  + Year 3 - End of life - no more updates
  + One new branch each year - should ideally fork from the OP-TEE
release following a TF-A release
  + Ideally working with fixed tags for optee_client and optee_test -
not a floating branch
  + Maintained by interested vendors or Qualcomm only if no other
  + Minimal or no impact on normal upstream work

Any other topics?

Cheers,
Jens
